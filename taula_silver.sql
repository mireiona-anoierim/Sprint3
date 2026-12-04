CREATE OR REPLACE TABLE
  `sprint3-516309`.`sprint3_silver.products_clean` AS
SELECT
  id AS product_id, 
  product_name AS name,
  CAST(price AS FLOAT64) AS price,
  colour,
  weight,
  CAST(REPLACE('WH-4', 'WH-', '') AS INT64) AS warehouse_id,
  category,
  brand,
  cost,
  launch_date
  
FROM
   `sprint3-516309`.`sprint3_bronze.products_raw`;


select *
from `sprint3-516309`.`sprint3_silver.products_clean`;