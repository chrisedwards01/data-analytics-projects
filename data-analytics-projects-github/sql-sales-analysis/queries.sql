-- Total Sales
SELECT SUM(sales) AS total_sales
FROM superstore;

-- Total Profit
SELECT SUM(profit) AS total_profit
FROM superstore;

-- Sales by Region
SELECT region, SUM(sales) AS total_sales
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- Monthly Sales Trend
SELECT DATE_TRUNC('month', order_date) AS month,
SUM(sales) AS sales
FROM superstore
GROUP BY month
ORDER BY month;

-- Top 10 Products
SELECT product_name,
SUM(sales) AS total_sales
FROM superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;
