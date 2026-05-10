drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
dicountPercentage NUMERIC(8,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

--data exploration 

-- count
SELECT COUNT(*) from zepto;

SELECT * from zepto
LIMIT 10;

--null values 
SELECT * from zepto
WHERE name IS NULL 
OR 
category IS NULL 
OR 
mrp IS NULL 
OR
dicountPercentage IS NULL 
OR 
availableQuantity IS NULL 
OR 
discountedSellingPrice IS NULL
OR 
weightInGms IS NULL 
OR 
outOfStock IS NULL 
OR 
quantity IS NULL;

--different product category 
SELECT DISTINCT category 
from zepto
ORDER BY category

--products in stock  vs out of stock 
SELECT outOfStock, COUNT(sku_id)
from zepto 
GROUP BY outOfStock

--product name present multiple times 
SELECT name,COUNT(sku_id) as "Number of SKUs"
FROM zepto
GROUP BY name
HAVING COUNT(sku_id)>1
ORDER BY COUNT(sku_id) DESC

--data cleaning 

--product with price 0 

SELECT * from zepto 
WHERE mrp= 0 OR discountedSellingPrice = 0 

DELETE from zepto 
WHERE mrp = 0 

--convert paisa into rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedSellingPrice = discountedSellingPrice/100.0 


SELECT mrp,discountedSellingPrice from zepto 

ALTER TABLE zepto 
RENAME COLUMN dicountPercentage TO dicountPercent;

ALTER TABLE zepto 
RENAME COLUMN dicountpercent TO discountpercent;

-- Q1. Find the top 10 best-value products based on the discount percentage.
SELECT DISTINCT name, mrp, discountpercent
FROM zepto
ORDER BY discountpercent DESC
LIMIT 10; 

--Q2.What are the Products with High MRP but Out of Stock
SELECT DISTINCT name,mrp 
FROM zepto 
WHERE outOfStock = TRUE and mrp>300
ORDER BY mrp DESC 

--Q3.Calculate Estimated Revenue for each category
SELECT category, 
SUM(discountedSellingPrice * quantity) as total_revenue 
FROM zepto 
GROUP BY category 
ORDER by total_revenue

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name, mrp, discountPercent 
FROM zepto
WHERE mrp>500 and discountPercent<10
ORDER by mrp DESC,discountPercent DESC 

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
SELECT category, ROUND(AVG(discountPercent),2) as Average_Discount
FROM zepto 
GROUP BY category 
ORDER BY Average_Discount DESC
LIMIT 5 

-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name,weightInGms,discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) as price_per_gram
From zepto 
WHERE weightInGms >=100
ORDER BY price_per_gram

--Q7.Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name,weightInGms,
CASE  WHEN weightInGms<1000 THEN 'LOW'
	  WHEN weightInGms<5000 THEN 'Medium'
	  ELSE 'Bulk'
	  END AS weight_category 
from zepto 

--Q8.What is the Total Inventory Weight Per Category 
SELECT category,
SUM(weightInGms*availableQuantity) as total_weight
FROM zepto 
GROUP BY category 
ORDER BY total_weight 