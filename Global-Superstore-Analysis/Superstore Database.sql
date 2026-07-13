USE global_superstore_analysis;
DESCRIBE superstore;

SELECT 
ROUND(SUM(sales),2)Total_sales
FROM superstore;

SELECT 
ROUND(SUM(profit),2) Total_profit
FROM superstore;

SELECT 
COUNT(DISTINCT order_id)Total_orders
FROM superstore;

SELECT category,
ROUND(SUM(sales),2) Total_sales
FROM superstore
GROUP BY category
ORDER BY Total_sales DESC;

SELECT category,
ROUND(SUM(profit),2) Total_profit
FROM superstore
GROUP BY category
ORDER BY Total_profit DESC;

SELECT country,
ROUND(SUM(sales),2) Total_sales
FROM superstore
GROUP BY country
ORDER BY Total_sales DESC LIMIT 5;

SELECT customer_name,
ROUND(SUM(sales),2) Total_sales
FROM superstore
GROUP BY customer_name
ORDER BY Total_sales DESC LIMIT 5;

SELECT Product_Name,
ROUND(SUM(profit),2) Total_profit
FROM superstore
GROUP BY Product_Name
ORDER BY Total_profit DESC LIMIT 10;

SELECT Product_Name,
ROUND(SUM(sales),2) Total_sales
FROM superstore
GROUP BY Product_Name
ORDER BY Total_sales DESC LIMIT 10;

SELECT 
CASE 
WHEN Discount =0 THEN 'NO Discount'
WHEN Discount =0.2 THEN 'Low Discount'
WHEN Discount =0.5 THEN 'Medium Discount'
ELSE 'High Discount' END Discount_group,
ROUND(SUM(sales),2) Total_sales,
ROUND(SUM(profit),2) Total_profit
FROM superstore
GROUP BY Discount_group;

SELECT Region,
ROUND(SUM(sales),2) Total_sales,
ROUND(SUM(profit),2) Total_profit
FROM superstore
GROUP BY Region
ORDER BY Total_profit desc;

SELECT Customer_name,
ROUND(SUM(Profit),2) Total_Profit
FROM superstore
GROUP BY Customer_Name
ORDER BY Total_profit DESC LIMIT 5;

WITH customer_sales AS (
SELECT Customer_Name,
SUM(Sales) Total_sales
FROM superstore
GROUP BY Customer_Name)
SELECT * FROM Customer_sales
WHERE Total_sales >
(SELECT AVG(Total_sales)
FROM customer_sales);

WITH category_profit AS
(SELECT Category,
SUM(Profit) AS total_profit
FROM superstore
GROUP BY Category
)SELECT *
FROM category_profit
WHERE total_profit >
(SELECT AVG(total_profit)
FROM category_profit
);

SELECT ROW_NUMBER() OVER(ORDER BY SUM(Sales) DESC) AS row_num,
Customer_Name,
SUM(Sales) AS total_sales
FROM superstore
GROUP BY Customer_Name;

SELECT RANK() OVER(ORDER BY SUM(Sales) DESC) AS sales_rank,
Customer_Name,
SUM(Sales) AS total_sales
FROM superstore
GROUP BY Customer_Name;



