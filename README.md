# Sakila Database SQL Analysis 🎬📀

This repository contains an in-depth SQL analysis of the **Sakila** sample database. The project simulates the business logic of a DVD rental store, utilizing complex queries to extract insights regarding customer behavior, inventory management, and store revenue.

## 👤 Author & Group Information
* **Name:** German Eduardo Meins Aguila
* **Student ID:** NF1028738
* **Group:** 8
*(Note: This project was developed as part of SQL Assignment 2).*

---

## 📂 Project Structure

This repository includes the following SQL scripts:

* **`Sakila.sql`**: The foundational schema and data dump for the Sakila database. It contains the creation and population of all necessary tables (e.g., `film`, `actor`, `customer`, `rental`, `payment`, `inventory`).
* **`SQL_Assignment_2_Group8.sql`**: The main assignment script containing all the custom SQL queries written by Group 8 to answer specific business and analytical questions.

---

## 🚀 Key SQL Concepts Demonstrated

The queries within this assignment demonstrate proficiency in relational database querying, including:

### 1. Advanced Joins
* Connecting multiple tables (`INNER JOIN`, `LEFT JOIN`) to bridge data between customers, rentals, payments, and films.

### 2. Data Aggregation & Grouping
* Using aggregate functions (`COUNT()`, `SUM()`, `AVG()`) combined with `GROUP BY` to calculate metrics like total revenue per store, most rented movie categories, or top-paying customers.

### 3. Subqueries & Filtering
* Implementing nested queries and complex `WHERE` / `HAVING` clauses to filter datasets based on specific, multi-layered business conditions.

---

## 📋 Prerequisites

To execute the scripts in this repository, you will need:
* A SQL database management system (e.g., **MySQL Server**).
* A database client or IDE (e.g., **MySQL Workbench**, DBeaver, or DataGrip).

---

## 💻 How to Run the Project

1. **Clone the repository:**
   ```bash
   git clone <your-gitlab-repository-url>