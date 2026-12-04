
CREATE OR REPLACE EXTERNAL TABLE
`sprint3-516309.sprint3_bronze.companies_raw`
(
  company_id STRING,
  company_name STRING,
  phone STRING,
  email STRING,
  country STRING,
  website STRING
)
OPTIONS (
  format = 'CSV',
  uris = ['gs://bootcamp-data-analytics-public/ERP/companies.csv'],
  skip_leading_rows = 1,
  field_delimiter = ',',
  allow_jagged_rows = false
);


select *
from`sprint3-516309.sprint3_bronze.companies_raw`
limit 10;

