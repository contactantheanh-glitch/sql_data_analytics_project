-- Comparing the current value to a target value
-- Helps measure success and compare performance
-- current[measure] - target[measure]

-- Analyze the yearly performance of products
-- by comparing [each product's sales]  
-- to both its [average sales] performance and the [previous year's sales].

WITH yearly_product_sales AS (
SELECT
	YEAR(f.order_date) AS order_year,
	p.product_name,
	sum(f.sales_amount) AS current_sales
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
	ON f.product_key = p.product_key
	WHERE order_date IS NOT NULL
GROUP BY 
	year(f.order_date),
	p.product_name
) 
SELECT 
order_year,
product_name,
current_sales,
avg(current_sales) OVER (PARTITION BY product_name) AS avg_sales,
current_sales - avg(current_sales) OVER (PARTITION BY product_name) AS diff_avg,
CASE WHEN current_sales - avg(current_sales) OVER (PARTITION BY product_name) > 0 THEN 'Above Avg'
	WHEN current_sales - avg(current_sales) OVER (PARTITION BY product_name) < 0 THEN 'Below Avg'
	ELSE 'Avg'
END avg_change,
-- Year-over-year Analysis
lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_year ASC) previous_year_sales,
current_sales - lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_year ASC) diff_previous_year_sales,
CASE WHEN current_sales - lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_year ASC) > 0 THEN 'Increase'
	WHEN current_sales - lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_year ASC) < 0 THEN 'Decrease'
	ELSE 'No Change'
END previous_year_change
FROM yearly_product_sales
ORDER BY product_name, order_year;


--- Analyze the monthly performance of products
--- by comparing [each product's sales]
--- to both its [average sales] performance and the [previous year's sales]

WITH monthly_product_sales AS (
SELECT
	month(f.order_date) AS order_month,
	p.product_name,
	sum(f.sales_amount) AS current_sales
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
	ON f.product_key = p.product_key
	WHERE order_date IS NOT NULL
GROUP BY 
	month(f.order_date),
	p.product_name
) 
SELECT 
order_month,
product_name,
current_sales,
avg(current_sales) OVER (PARTITION BY product_name) AS avg_sales,
current_sales - avg(current_sales) OVER (PARTITION BY product_name) AS diff_avg,
CASE WHEN current_sales - avg(current_sales) OVER (PARTITION BY product_name) > 0 THEN 'Above Avg'
	WHEN current_sales - avg(current_sales) OVER (PARTITION BY product_name) < 0 THEN 'Below Avg'
	ELSE 'Avg'
END avg_change,
-- Month-over-month Analysis
lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_month ASC) previous_month_sales,
current_sales - lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_month ASC) diff_previous_month_sales,
CASE WHEN current_sales - lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_month ASC) > 0 THEN 'Increase'
	WHEN current_sales - lag(current_sales) OVER (PARTITION BY product_name ORDER BY order_month ASC) < 0 THEN 'Decrease'
	ELSE 'No Change'
END previous_month_change
FROM monthly_product_sales
ORDER BY product_name, order_month;
