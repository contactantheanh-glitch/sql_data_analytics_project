-- Aggregate the data progressively over time
-- Understand whether our business is growing or declining
-- total [cumulative measure] by [date dimension]

-- Calculate the total sales per month and the running total of sales over time and over a single year
-- and moving average over time
SELECT
order_date,
total_sales,
sum(total_sales) OVER (PARTITION BY YEAR(order_date) ORDER BY order_date ASC) AS running_total_sales_over_year,
avg(avg_price) OVER (PARTITION BY YEAR(order_date) ORDER BY order_date ASC) AS moving_average_price_over_year,
sum(total_sales) OVER (ORDER BY order_date ASC) AS running_total_sales_over_time,
avg(avg_price) OVER (ORDER BY order_date) AS moving_average_price_over_time
FROM
	(
	SELECT
	datetrunc(MONTH, order_date) AS order_date, -- change granularity here
	sum(sales_amount) AS total_sales,
	avg(price) AS avg_price
	FROM gold.fact_sales
	WHERE order_date IS NOT NULL 
	GROUP BY datetrunc(MONTH, order_date) -- -- change granularity here
)t
