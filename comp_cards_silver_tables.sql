CREATE OR REPLACE TABLE
  `sprint3-516309`.sprint3_silver.credit_cards_clean AS
SELECT
  *
FROM
  `sprint3-516309`.sprint3_bronze.credit_cards_raw;


CREATE OR REPLACE TABLE
  `sprint3-516309`.sprint3_silver.companies_clean AS
SELECT
  *
FROM
  `sprint3-516309`.sprint3_bronze.companies_raw;



