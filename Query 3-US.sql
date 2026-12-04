CREATE EXTERNAL TABLE 
`sprint3-516309.sprint3_bronze.american_users_raw`

  OPTIONS (
  format = 'CSV',
  uris = ['gs://bootcamp-data-analytics-public/CRM/american_users.csv']
  );


select * 
from `sprint3-516309.sprint3_bronze.american_users_raw`
limit 10;



