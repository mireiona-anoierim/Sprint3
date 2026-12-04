CREATE EXTERNAL TABLE 
`sprint3-516309.sprint3_bronze.credit_cards_raw`

  OPTIONS (
  format = 'CSV',
  uris = ['gs://bootcamp-data-analytics-public/CRM/credit_cards.csv']
  );


select * 
from `sprint3-516309.sprint3_bronze.credit_cards_raw`
limit 10;


