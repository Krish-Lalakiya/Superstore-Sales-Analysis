USE superstore_db;

-- 1. Check karo order_date kis format mein hai (DD/MM/YYYY ya MM/DD/YYYY)
SELECT order_date FROM superstore_sales LIMIT 5;

-- 2. Yearly Sales Trend (assuming DD/MM/YYYY format)
SELECT 
    YEAR(STR_TO_DATE(order_date, '%d/%m/%Y')) AS order_year,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_sales
GROUP BY order_year
ORDER BY order_year;

-- 3. Monthly Sales Trend (sab years mila kar best months kaunse hain)
SELECT 
    MONTH(STR_TO_DATE(order_date, '%d/%m/%Y')) AS month_num,
    MONTHNAME(STR_TO_DATE(order_date, '%d/%m/%Y')) AS month_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_sales
GROUP BY month_num, month_name
ORDER BY month_num;