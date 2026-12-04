CREATE OR REPLACE TABLE
  `sprint3-516309.sprint3_gold.product_sales_ranking`  AS

SELECT
p.product_id,
p.name,
p.price,
p.color,
count(t.individual_product_id) AS total_sold

FROM
`sprint3-516309`.`sprint3_silver.products_clean` p

LEFT JOIN (
  SELECT 
    individual_product_id
  FROM `sprint3_silver.transactions_clean` t, 
  UNNEST(t.product_ids) AS individual_product_id
) t
ON t.individual_product_id = p.product_id

GROUP BY 
p.product_id,
p.name,
p.price,
p.color

ORDER BY total_sold;

