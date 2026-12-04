CREATE EXTERNAL TABLE 
`sprint3-516309.sprint3_bronze.european_users_raw`

  OPTIONS (
  format = 'CSV',
  uris = ['gs://bootcamp-data-analytics-public/CRM/european_users.csv']
  );


select * 
from `sprint3-516309.sprint3_bronze.european_users_raw`
limit 10;