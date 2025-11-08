use inventory;

select *from zepto;

-- data cleaning

select *from zepto
where mrp = 0 or discountedsellingprice=0;

DELETE FROM zepto 
WHERE
    mrp = 0;

-- convert paise to rupee

UPDATE zepto 
SET 
    mrp = mrp / 100.0,
    discountedsellingprice = discountedsellingprice / 100.0;
    
update zepto
set discountpercent = discountpercent/100.0;

-- Different product Categories

SELECT DISTINCT
    (category) AS different_category
FROM
    zepto;
    
-- products are in stock VS out of stock


SELECT 
    outofstock, COUNT(name)
FROM
    zepto
GROUP BY outofstock;

-- product names are present multiple times

SELECT 
    name, COUNT(mrp) AS 'number of times'
FROM
    zepto
GROUP BY name
HAVING COUNT(mrp) > 1
ORDER BY COUNT(mrp) DESC;


-- Find top 10 best value products based on the dicountes percentage

SELECT 
    name,mrp, AVG(discountpercent) AS 'average discount'
FROM
    zepto
GROUP BY name,mrp
ORDER BY AVG(discountpercent) DESC
LIMIT 10;

-- What are the product with high mrp and out of stock

SELECT 
    name, mrp
FROM
    zepto
WHERE
    outofstock = 'true' AND mrp > 300
ORDER BY mrp DESC;

-- Calculate estimated  revenue from each category

SELECT 
    category,
    SUM(discountedsellingprice * availablequantity) AS 'Total Revenue'
FROM
    zepto
GROUP BY category
ORDER BY SUM(discountedsellingprice * availablequantity) DESC;

-- find all product where mrp is greater that 500 and discount is less than 10%

SELECT 
    name, mrp, discountpercent
FROM
    zepto
WHERE
    mrp > 500 AND discountpercent < 0.10
GROUP BY name , mrp , discountpercent
ORDER BY mrp DESC , discountpercent DESC;

--  Identify top 5 category offering  highest average discount

SELECT 
    category,
    ROUND(AVG(discountpercent), 2) AS 'Average discount'
FROM
    zepto
GROUP BY category
ORDER BY AVG(discountpercent) DESC
LIMIT 5;

-- Find the price per gram for product above 100g and sort by best values

SELECT DISTINCT
    name,
    discountedsellingprice,
    weightingms,
    ROUND(discountedsellingprice / weightingms, 2) AS 'Per/g cost'
FROM
    zepto
WHERE
    weightingms >= 100
GROUP BY name , weightingms , discountedsellingprice
ORDER BY ROUND(discountedsellingprice / weightingms, 2) DESC;

-- Group the product into categories like low ,medium,high

SELECT 
    name,
    weightingms,
    CASE
        WHEN weightingms < 1000 THEN 'Low'
        WHEN weightingms < 5000 THEN 'Medium'
        ELSE 'Bulk'
    END AS 'weight category'
FROM
    zepto
GROUP BY name , weightingms;

-- What is the Total inventory weight per category

SELECT 
    category, SUM(weightingms*availablequantity) AS 'Total Weight'
FROM
    zepto
GROUP BY category
ORDER BY SUM(weightingms*availablequantity);





