-- Analyze how an individual part is performiing compared to the overall,
-- allowing to understand which category has the greatest impact on the business.
-- [measure]/total[measure] * 100 by [Dimension]

-- Which categories contribute the most to overall sales?
WITH category_sales AS (
	SELECT
	category,
	sum(sales_amount) AS total_sales
	FROM gold.fact_sales f 
	LEFT JOIN gold.dim_products p 
	ON p.product_key = f.product_key
	GROUP BY category
)
SELECT 
category,
total_sales,
sum(total_sales) OVER () AS overall_sales,
concat(round((CAST(total_sales AS float) / sum(total_sales) OVER ()) * 100, 2), '%') AS percentage_of_total
FROM category_sales
ORDER BY total_sales DESC ;

-- Which categories contribute the most to overall orders?

WITH category_orders AS (
	SELECT 
	category,
	count(f.ORDER_NUMBER) AS total_orders -- use count(f.order_number) instead of count(distinct.order_number) because a customer can order multiple things in an order
	FROM gold.fact_sales f
	LEFT JOIN gold.dim_products dp
	ON f.product_key = dp.product_key
	GROUP BY category
)
SELECT
category,
total_orders,
sum(total_orders) OVER () AS overall_orders,
concat(round(CAST(total_orders AS float) / sum(total_orders) OVER () * 100, 2), '%') AS percentage_of_total
FROM category_orders;

-- Which categories contribute the most to overall number of customers?

WITH category_customers AS (
	SELECT
	category,
	count(customer_key) AS total_customers
	FROM gold.fact_sales f
	LEFT JOIN gold.dim_products p
	ON p.product_key = f.product_key
	GROUP BY category
) 
SELECT 
category,
total_customers,
sum(total_customers) OVER () AS overall_customers,
concat(round(CAST(total_customers AS float) / sum(total_customers) OVER () * 100, 2), '%') AS percentage_of_total
FROM category_customers
