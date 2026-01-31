-- Imtiaz Adar -- E-commerce Project
-- 0. Select all
SELECT * FROM superstore_orders;

-- 1. Product wise total sale and average profit
SELECT product_name, SUM(sales) AS total_sale, AVG(profit) AS avg_profit FROM superstore_orders
GROUP BY product_name ORDER BY total_sale DESC;

-- 2. Segment wise customer demand(quantity)
SELECT segment, SUM(quantity) AS total_quantity FROM superstore_orders GROUP BY segment ORDER BY total_quantity DESC;

-- 3. Ranking segment by quantity
SELECT segment, SUM(quantity) AS total_quantity, RANK() OVER(ORDER BY SUM(quantity) DESC) AS ranking FROM superstore_orders
GROUP BY segment;

-- 4. Category wise sales and profit
SELECT category, SUM(sales) as total_sale, SUM(profit) as total_profit FROM superstore_orders GROUP BY category ORDER BY
total_sale DESC;

-- 5. Sub category performance
SELECT sub_category, SUM(sales) AS total_sale, AVG(profit) as avg_profit FROM superstore_orders GROUP BY sub_category
ORDER BY total_sale DESC;

-- 6. Monthly sale
SELECT order_date AS month, SUM(sales) as total_sale FROM 
superstore_orders GROUP BY month ORDER by month;

-- 7. Profit margin
SELECT category, ROUND(SUM(profit)::numeric / SUM(sales)::numeric * 100, 2) as profit_margin_pct FROM superstore_orders
GROUP BY category;

-- 8. Top 10 best selling products by sale amount
SELECT product_name, SUM(sales) as total_sale FROM superstore_orders GROUP BY product_name ORDER BY total_sale DESC
LIMIT 10;

-- 9. Top 10 best selling(ordered) products by quantity
SELECT product_name, COUNT(quantity) as total_quantity FROM superstore_orders GROUP BY product_name ORDER BY total_quantity DESC
LIMIT 10;

-- 10. Products sold in loss
SELECT product_name, SUM(profit) as total_profits FROM superstore_orders GROUP BY product_name HAVING
SUM(profit) < 0  ORDER BY total_profits;
