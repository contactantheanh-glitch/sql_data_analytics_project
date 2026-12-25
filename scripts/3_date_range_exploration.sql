-- Identify the earliest and latest dates (boundaries).
-- Understand the scope of data and the timespan.
-- MIN/MAX [Date Dimension]

-- find the date of the first and last order
-- how many years of sales are available
SELECT 
min(order_date) AS first_order_date,
max(order_date) AS last_order_date,
datediff(YEAR, min(order_date), max(order_date)) AS order_range_years,
datediff(MONTH, min(order_date), max(order_date)) AS order_range_months
FROM gold.fact_sales

-- find the youngest and the oldest customer
SELECT
min(birthdate) AS oldest_birthdate,
datediff(YEAR, min(birthdate), getdate()) AS oldest_age,
max(birthdate) AS youngest_birthdate,
datediff(YEAR, max(birthdate), getdate()) AS youngest_age
FROM gold.dim_customers

