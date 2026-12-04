CREATE EXTERNAL TABLE
`sprint3-516309.sprint3_bronze.transactions_raw`

OPTIONS (
  format = 'CSV',
  uris = ['gs://bootcamp-data-analytics-public/ERP/transactions.csv'],
  field_delimiter = ';'
);