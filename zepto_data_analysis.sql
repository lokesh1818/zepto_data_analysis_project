drop table if exists zepto;

create table zepto(
sku_id SERIAL PRIMARY KEY,
category varchar(120),
name varchar(150) not null,
mrp numeric(8,2),
discountPercent numeric(5,2),
availableQuantity integer,
discountedSellingPrice numeric(8,2),
weightInGms integer,
outOfStock boolean,
quantity integer
);

--Data Exploration 

--count rows
select count(*) from zepto;
--data of 10 rows
select * from zepto 
limit 10;
--check for any null values 
select * from zepto 
where category is null 
or 
name is null 
or
mrp is null 
or
discountPercent is null 
or
availableQuantity is null
or 
discountedSellingPrice is null 
or
weightInGms is null 
or 
outOfStock is null 
or 
quantity is null 
--view unique products
select distinct category 
from zepto
order by category
--products in stock vs out of stock
select outOfStock, count(*)
from zepto 
group by outOfStock;
--name and quantity of avilable in descending order
select name ,count(quantity) as available
from zepto 
group by name
order by available desc
--name with more price
select distinct name,mrp from
zepto where mrp = (select max(mrp) from zepto)
--data cleaning
select * from zepto
where mrp = 0 or discountedSellingPrice =0;
--clean by deleteing
delete from zepto 
where mrp = 0;
--convert paise to rupee
update zepto
set mrp = mrp/100.0 ,
discountedSellingPrice = discountedSellingPrice/100.0;
 -- mrp ,discountsellingprice
 select mrp, discountedSellingPrice from zepto;
 ----data analysis

-- Q1. Find the top 10 best-value products based on the discount percentage.
select distinct name ,mrp,discountedSellingPrice 
from zepto 
order by discountedSellingPrice desc 
limit 10;
--Q2.What are the Products with High MRP but Out of Stock
select distinct name ,mrp
from zepto 
where outOfStock = True and mrp > 300
order by mrp desc;

--Q3.Calculate Estimated Revenue for each category
select  category,
sum(discountedSellingPrice * availableQuantity) as total_revenue 
from zepto
group by category
order by total_revenue;
-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.
SELECT DISTINCT name, mrp, discountPercent
FROM zepto
WHERE mrp > 500 AND discountPercent < 10
ORDER BY mrp DESC, discountPercent DESC;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.
select category ,Round(avg(discountPercent),2) as avg_discount
from zepto 
GROUP BY category
ORDER BY avg_discount DESC
LIMIT 5;
-- Q6. Find the price per gram for products above 100g and sort by best value.
SELECT DISTINCT name, weightInGms, discountedSellingPrice,
ROUND(discountedSellingPrice/weightInGms,2) AS price_per_gram
FROM zepto
WHERE weightInGms >= 100
ORDER BY price_per_gram;
--Q7.Group the products into categories like Low, Medium, Bulk.
SELECT DISTINCT name, weightInGms,
CASE WHEN weightInGms < 1000 THEN 'Low'
	WHEN weightInGms < 5000 THEN 'Medium'
	ELSE 'Bulk'
	END AS weight_category
FROM zepto;
--Q8.What is the Total Inventory Weight Per Category 
SELECT category,
SUM(weightInGms * availableQuantity) AS total_weight
FROM zepto
GROUP BY category
ORDER BY total_weight;

