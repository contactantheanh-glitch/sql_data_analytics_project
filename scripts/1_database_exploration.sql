-- Explore All Objects in the Database
SELECT 
*
FROM information_schema.tables

-- Explore All Columns in the Database
SELECT
*
FROM information_schema.columns
WHERE table_name = 'dim_customers'

