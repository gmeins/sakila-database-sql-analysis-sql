
## Use Data base Sakila.
## SQL Query Question 1 ##
SELECT f.title AS film_title,r_count.rental_count, 
    NTILE(4) OVER (ORDER BY r_count.rental_count DESC) AS rental_quartile 
FROM 
    film f 
JOIN 
    ( 
        SELECT 
            i.film_id, 
            COUNT(r.rental_id) AS rental_count 
        FROM 
            inventory i 
        JOIN 
            rental r ON i.inventory_id = r.inventory_id 
        GROUP BY 
            i.film_id 
    ) r_count ON f.film_id = r_count.film_id 
ORDER BY 
    rental_quartile, 
    r_count.rental_count DESC; 
    
## SQL Query Question 2 ##
SELECT  
    c.name, 
    f.title, 
    f.rental_rate, 
    avgc.avg_r 
FROM category c 
JOIN film_category fc ON c.category_id = fc.category_id 
JOIN film f ON f.film_id = fc.film_id 
JOIN ( 
    SELECT  
        fc.category_id, 
        ROUND (AVG(f.rental_rate),2) AS avg_r 
    FROM film f 
    JOIN film_category fc ON f.film_id = fc.film_id 
    GROUP BY fc.category_id 
) avgc ON avgc.category_id = c.category_id 
WHERE f.rental_rate > avgc.avg_r 
ORDER BY c.name, f.rental_rate DESC; 

## SQL Query Question 3 ##
SELECT 
    f.title AS film_title, 
    l.name AS language, 
    f.replacement_cost, 
    RANK() OVER ( 
        PARTITION BY l.language_id 
        ORDER BY f.replacement_cost DESC 
    ) AS replacement_rank 
FROM film f 
JOIN language l 
    ON f.language_id = l.language_id 
ORDER BY 
    l.name, 
    replacement_rank; 
    
## SQL Query Question 4 ##
WITH rental_order AS ( 
    SELECT 
        r.customer_id, 
        r.rental_date, 
        LAG(r.rental_date) OVER ( 
            PARTITION BY r.customer_id 
            ORDER BY r.rental_date 
        ) AS previous_rental 
    FROM rental r 
) 
SELECT 
    customer_id, 
    rental_date, 
    previous_rental, 
    DATEDIFF(rental_date, previous_rental) AS interval_days 
FROM rental_order 
WHERE previous_rental IS NOT NULL 
ORDER BY 
    customer_id, 
    rental_date; 
    
## SQL Query Question 5 ##
SELECT 
    c.name AS category_name, 
    COUNT(r.rental_id) AS total_rentals 
FROM category AS c 
JOIN film_category AS fc 
    ON fc.category_id = c.category_id 
JOIN film AS f 
    ON f.film_id = fc.film_id 
JOIN inventory AS i 
    ON i.film_id = f.film_id 
JOIN rental AS r 
    ON r.inventory_id = i.inventory_id 
GROUP BY c.category_id, c.name 
ORDER BY total_rentals DESC 
LIMIT 10; 

## SQL Query Question 6 ##
WITH customer_days AS ( 
    SELECT DISTINCT 
        customer_id, 
        DATE(rental_date) AS rental_day 
    FROM rental 

), 
marked_days AS ( 
    SELECT customer_id, rental_day, prev_day, 
        CASE 
            WHEN prev_day IS NULL 
                 OR DATEDIFF(rental_day, prev_day) > 1 
            THEN 1 
            ELSE 0 
        END AS start_flag 
    FROM ( 
        SELECT customer_id, rental_day, 
            LAG(rental_day) OVER ( 
                PARTITION BY customer_id 
                ORDER BY rental_day 
            ) AS prev_day 
        FROM customer_days 
    ) AS t 
), 
streak_groups AS ( 
    SELECT customer_id, rental_day, 
        SUM(start_flag) OVER ( 
            PARTITION BY customer_id 
            ORDER BY rental_day 
        ) AS streak_id 
    FROM marked_days 
), 
streak_result AS ( 
    SELECT customer_id, streak_id, 
        MIN(rental_day) AS streak_start, 
        MAX(rental_day) AS streak_end, 
        DATEDIFF(MAX(rental_day), MIN(rental_day)) + 1 AS streak_length 
    FROM streak_groups 
    GROUP BY customer_id, streak_id 
) 
SELECT 
    sr.customer_id, 
    sr.streak_start, 
    sr.streak_end, 
    sr.streak_length 
FROM streak_result AS sr 
JOIN ( 
    SELECT 
        customer_id, 
        MAX(streak_length) AS max_streak 
    FROM streak_result 
    GROUP BY customer_id 
) AS mx 
    ON sr.customer_id = mx.customer_id 
   AND sr.streak_length = mx.max_streak 
ORDER BY sr.customer_id; 

## SQL Query Question 7 ##
SELECT 
    category_name, title, film_rentals, category_total, 
    ROUND(film_rentals * 100.0 / category_total,2)
    AS contribution_percent 
FROM ( 
    SELECT 
        c.category_id, 
        c.name AS category_name, 
        f.title, 
        COUNT(r.rental_id) AS film_rentals, 
        SUM(COUNT(r.rental_id)) OVER ( 
            PARTITION BY c.category_id 
        ) AS category_total 
    FROM category AS c 
    JOIN film_category AS fc 
        ON fc.category_id = c.category_id 
    JOIN film AS f 
        ON f.film_id = fc.film_id 
    JOIN inventory AS i 
        ON i.film_id = f.film_id 
    JOIN rental AS r 
        ON r.inventory_id = i.inventory_id 
    GROUP BY 
        c.category_id, 
        c.name, 
        f.film_id, 
        f.title 
) AS t 
ORDER BY 
    category_name, 
    contribution_percent DESC; 