# ⚡ Zepto Operations & Sales Analysis
[![SQL](https://img.shields.io/badge/SQL-PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org/)


This project involves a deep dive into Zepto's operational data to analyze delivery performance, product category popularity, and customer purchasing trends using advanced SQL queries.

## 📌 Project Overview
The goal of this analysis is to extract actionable insights from the Zepto dataset, focusing on:
* **Order Efficiency:** Analyzing delivery times and bottleneck periods.
* **Product Performance:** Identifying top-selling categories and revenue contributors.
* **Customer Behavior:** Segmenting users based on order frequency and average order value (AOV).

## 🛠️ Tech Stack
* **Database:** PostgreSQL / MySQL
* **Tools:** SQL Shell (psql), DBeaver, or pgAdmin
* **Data Source:** `zepto_v2.csv` (included in repository)

## 🔍 Key SQL Insights
The [Zepto.sql](https://github.com/bsanghvi78/Zepto/blob/main/Zepto.sql) file contains queries addressing:
1. **Total Revenue Trends:** Monthly and weekly sales growth.
2. **Category Deep-dive:** Which grocery segments have the highest turnover?
3. **Delivery Lag:** Calculation of the difference between "Expected" vs "Actual" delivery times.

### Sample Query: Top Categories by Revenue
```sql
SELECT 
    category_name, 
    SUM(order_amount) AS total_revenue,
    COUNT(order_id) AS total_orders
FROM zepto_sales
GROUP BY category_name
ORDER BY total_revenue DESC
LIMIT 5;
```
## 🚀 Getting Started

* **Clone the Repository**

  ```bash
  git clone https://github.com/bsanghvi78/Zepto.git
  ```

* **Import the Dataset**

  * Use the `zepto_v2.csv` file to populate your SQL database table.
  * Ensure the table schema matches the dataset structure before importing.

* **Run the SQL Queries**

  * Execute the scripts available in `Zepto.sql`.
  * These queries contain the business logic and analytical insights for the project.

---

## 📁 Repository Structure

* **`Zepto.sql`**

  * Contains all SQL queries
  * Includes business logic and analytical queries

* **`zepto_v2.csv`**

  * Primary dataset used in the project
  * Contains sales and delivery-related records
