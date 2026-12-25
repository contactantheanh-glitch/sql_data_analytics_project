-- Calculate the key metric of the business (Big Numbers)
-- Highest Level of Aggregation | Lowest Level of Details

-- Find the Total Sales
SELECT sum(sales_amount) AS total_sales FROM gold.fact_sales;

-- Find how many items are sold
SELECT sum(quantity) AS total_quantity FROM gold.fact_sales;

-- Find the average selling price
SELECT avg(price) AS avg_price FROM gold.fact_sales;

-- Find the total number of Orders
SELECT count(order_number) AS total_orders FROM gold.fact_sales;
SELECT count (DISTINCT order_number) AS total_orders FROM gold.fact_sales;
SELECT * FROM gold.fact_sales
--- Customers order several things in one order, so to count the total number of Orders, 
--- so it makes more sense to use count (distinct order_number).

-- Find the total number of products
SELECT count (product_key) AS total_products FROM gold.dim_products;
SELECT count (DISTINCT product_key) AS total_products FROM gold.dim_products;

-- Find the total number of customers
SELECT count(customer_key) AS total_customers FROM gold.dim_customers;
SELECT count(DISTINCT customer_key) AS total_customers FROM gold.dim_customers;

-- Find the total number of customers that has placed an order
SELECT count(DISTINCT customer_key) AS total_customers FROM gold.fact_sales;
--- All our registered customers did already place an order because
--- the number of customers that has placed an order equals the total number of customers (18,484)

-- Generate a report that shows all key metrics of the business

SELECT 'Total Sales' AS measure_name, sum(sales_amount) AS measure_value  FROM gold.fact_sales
UNION ALL 
SELECT 'Total Quantity' AS measure_name, sum(quantity) AS measure_value  FROM gold.fact_sales
UNION ALL
SELECT 'Average Selling Price' AS measure_name, avg(price) AS measure_value  FROM gold.fact_sales
UNION ALL
SELECT 'Total Number of Orders' AS measure_name, count(DISTINCT order_number) AS measure_value  FROM gold.fact_sales
UNION ALL
SELECT 'Total Number of Products' AS measure_name, count(DISTINCT product_key) AS measure_value  FROM gold.dim_products
UNION ALL
SELECT 'Total Number of Customers' AS measure_name, count(DISTINCT customer_key) AS measure_value FROM gold.dim_customers
UNION ALL 
SELECT 'Total Number of Customers That Placed An Order' AS measure_name, count(DISTINCT customer_key) AS measure_value  FROM gold.fact_sales
