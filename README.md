# 🍕 Pizza Sales Analysis Using SQL

## 📌 Project Overview

This project focuses on analyzing pizza sales data using **MySQL** to identify sales trends, revenue patterns, customer ordering behaviour, and product performance.

The objective is to answer real-world business questions using SQL queries and extract meaningful insights from the sales data.

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **Language:** SQL
- **Concepts:** Data Aggregation, Joins, Subqueries, CTEs, Window Functions

## 📂 Database Tables

The project uses four tables:

| Table Name | Description |
|---|---|
| `orders` | Contains order details such as order ID, date, and time |
| `order_details` | Contains pizza IDs and quantities for each order |
| `pizzas` | Contains pizza size and price information |
| `pizza_types` | Contains pizza names, categories, and ingredients |

## 📊 Business Questions & Analysis

### Basic Analysis

**1. Retrieve the total number of orders placed.**

**2. Calculate the total revenue generated from pizza sales.**

**3. Identify the highest-priced pizza.**

**4. Identify the most common pizza size ordered.**

**5. List the top 5 most ordered pizza types along with their quantities.**

### Intermediate Analysis

**6. Find the total quantity of each pizza category ordered.**

**7. Determine the distribution of orders by hour of the day.**

**8. Find the category-wise distribution of pizzas.**

**9. Calculate the average number of pizzas ordered per day.**

**10. Determine the top 3 most ordered pizza types based on revenue.**

### Advanced Analysis

**11. Calculate the percentage contribution of each pizza type to total revenue.**

**12. Analyze the cumulative revenue generated over time.**

**13. Determine the top 3 pizza types based on revenue for each pizza category.**

## 🧠 SQL Concepts Used

Throughout this project, I applied the following SQL concepts:

- SELECT, WHERE, ORDER BY, LIMIT
- Aggregate Functions: `SUM()`, `COUNT()`, `AVG()`
- GROUP BY
- INNER JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- `ROW_NUMBER()`
- `SUM() OVER()`
- Cumulative Revenue Analysis
- Percentage Contribution Analysis

## 📈 Key Learnings

- Learned how to combine multiple tables using JOINs.
- Practised aggregating sales data to generate business metrics.
- Understood how to use CTEs to simplify complex queries.
- Applied window functions for ranking and cumulative calculations.
- Improved my ability to translate business questions into SQL queries.

## 📁 Project Structure

```text
Pizza-Sales-SQL-Analysis/
│
├── SQL/
│   └── pizza_sales_analysis.sql
│
├── Screenshots/
│   ├── Q1_Total_Orders.png
│   ├── Q2_Total_Revenue.png
│   ├── Q3_Highest_Priced_Pizza.png
│   ├── Q4_Common_Pizza_Size.png
│   ├── Q5_Top_5_Pizzas.png
│   ├── Q6_Category_Quantity.png
│   ├── Q7_Orders_By_Hour.png
│   ├── Q8_Category_Distribution.png
│   ├── Q9_Average_Pizzas_Per_Day.png
│   ├── Q10_Top_3_Pizzas_By_Revenue.png
│   ├── Q11_Revenue_Contribution.png
│   ├── Q12_Cumulative_Revenue.png
│   └── Q13_Top_3_By_Category.png
│
└── README.md
```

## 🚀 Conclusion

This project helped me strengthen my SQL skills through practical sales data analysis. It provided hands-on experience in solving business problems using MySQL, from basic aggregations to advanced analytical queries.

I look forward to applying these skills to more complex data analytics and data science projects.

---

**If you find this project useful, feel free to explore the SQL queries and share your feedback!**
