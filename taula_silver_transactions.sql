CREATE OR REPLACE TABLE
  `sprint3-516309`.`sprint3_silver.transactions_clean` AS

SELECT
  id AS transaction_id,
  card_id AS card_id,
  business_id AS business_id,
  CAST(timestamp AS TIMESTAMP) AS timestamp,
  IFNULL(SAFE_CAST(amount AS FLOAT64), 0) AS amount,
  declined AS declined,
  user_id AS user_id,
  SAFE_CAST(lat AS FLOAT64) AS lat,
  SAFE_CAST(longitude AS FLOAT64) AS longitude,

ARRAY(
  SELECT CAST(TRIM(element) AS INT64)
  FROM UNNEST(SPLIT(product_ids, ',')) AS element
) AS product_ids

FROM
   `sprint3-516309`.`sprint3_bronze.transactions_raw`;


select *
from `sprint3-516309`.`sprint3_silver.transactions_clean`;
