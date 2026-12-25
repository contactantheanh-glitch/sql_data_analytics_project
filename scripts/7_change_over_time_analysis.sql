-- Analyze how a measure evolves over time.
-- Help track trends and identify seasonality in data.
-- total [measure] by [date dimension]

-- Analyze Sales Performance over time (year)
SELECT 
YEAR(order_date) AS order_year,
sum(sales_amount) AS total_sales,
count(DISTINCT customer_key) AS total_customers,
sum(quantity) AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY year(order_date)
ORDER BY year(order_date) ASC;

-- Analyze Sales Performance over time (month)
SELECT 
month(order_date) AS order_month,
sum(sales_amount) AS total_sales,
count(DISTINCT customer_key) AS total_customers,
sum(quantity) AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY month(order_date)
ORDER BY month(order_date) ASC;

-- Analyze Sales Performance over time (month/year)
SELECT
	concat(MONTH(order_date), '/', year(order_date)) AS order_month_year,
	sum(sales_amount) AS total_sales,
	count(DISTINCT customer_key) AS total_customers,
	sum(quantity) AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY 
	datefromparts(YEAR(order_date), month(order_date), 1),
	concat(month(order_date), '/', year(order_date))
ORDER BY datefromparts(YEAR(order_date), month(order_date), 1) ASC;

SELECT
datetrunc(MONTH, order_date) AS order_date,
sum(sales_amount) AS total_sales,
count(DISTINCT customer_key) AS total_customers,
sum(quantity) AS total_quantity
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY datetrunc(MONTH, order_date)
ORDER BY datetrunc(MONTH, order_date);

