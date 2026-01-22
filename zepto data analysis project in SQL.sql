drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
Category VARCHAR(120),
name VARCHAR(150) NOT NULL,
mrp NUMERIC(8,2),
discountPercent NUMERIC(5,2),
availableQuantity INTEGER,
discountedSellingPrice NUMERIC(8,2),
weightInGms INTEGER,
outOfStock BOOLEAN,
quantity INTEGER
);

--Data Exploration

--count of rows
SELECT COUNT(*)
FROM zepto

--sample data
SELECT * FROM zepto
LIMIT 10;

----Null values
SELECT * FROM zepto
WHERE name is NULL
OR
mrp is NULL 
OR
discountPercent is NULL
OR	
availableQuantity is NULL
OR 
discountedSellingPrice is NULL
OR
weightInGms is NULL
OR 
outOfStock is NULL
OR
quantity is NULL;

--different product category
SELECT DISTINCT category
FROM zepto
ORDER BY category;

--Product in Stock and out of stock
SELECT outOfStock, COUNT(sku_id)
FROM zepto
GROUP BY outOfStock; 

--Product name present multiple times
SELECT name , COUNT (sku_id) as "Numbers of SKUs"
FROM zepto
GROUP BY name
HAVING count(sku_id) > 1
ORDER BY count(sku_id) DESC;

--DATA CLEANING
--Product with price = 0
SELECT * FROM zepto
WHERE mrp = 0 OR discountedsellingprice =0;

--now delete that row
DELETE FROM zepto
WHERE mrp = 0;

--Converted paisa into Rupees
UPDATE zepto
SET mrp = mrp/100.0,
discountedsellingprice = discountedsellingprice/100.0;

SELECT mrp, discountedsellingprice FROM zepto

--BUISNESSES INSIGHT

--Q1.Find the top-10 best valued product based on the discount percentage
SELECT DISTINCT name, mrp,discountpercent
FROM zepto
ORDER BY discountpercent DESC
LIMIT 10;

--Q2.What are the product with high MRP but out of stock
SELECT DISTINCT name,mrp
FROM zepto
WHERE  outOfStock = TRUE and mrp > 300
ORDER BY mrp DESC;

--Q3.Calculate estimate revanue for each category
SELECT category,
SUM(discountedsellingprice * availableQuantity) AS Total_revenue
FROM zepto
GROUP BY  category
ORDER BY Total_revenue;

--Q4.Find all product where MRP is greater then 500 and discount is less then 10%
SELECT DISTINCT name ,mrp,discountPercent
FROM zepto 
WHERE mrp > 500 and discountPercent < 10
ORDER BY mrp DESC , discountPercent DESC;

--Q5.Identify the top 5 categories offering the highest average discount percentage
SELECT category,
ROUND (AVG(discountPercent),2) AS avg_discount
FROM zepto
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;

--Q6.Find the price per grame for the product above 100g and sort by best values
SELECT DISTINCT name,weightInGms,discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS Price_per_grams
FROM zepto
WHERE weightInGms >= 100
ORDER BY Price_per_grams

--Q7.Group the product into category like low, medium and bulk
SELECT DISTINCT name,weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
     WHEN weightInGms < 5000 THEN 'medium'
	 ELSE 'Bulk'
	 END AS weight_category
FROM zepto;

--Q8.What is the total inventory weight per category
SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;







