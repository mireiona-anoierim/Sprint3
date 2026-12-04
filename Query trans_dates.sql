-- Llista el nom, país i data de les transaccions realitzades per empreses que van fer operacions entre 100 i 200 euros en alguna d'aquestes dates: 29-04-2015, 20-07-2018 o 13-03-2024.

SELECT timestamp, amount,
FROM `sprint3-516309.sprint3_bronze.transactions_raw` t
ON t.business_id = c.company_id
JOIN `sprint3-516309.sprint3_bronze.companies_raw` c
WHERE amount BETWEEN 100 AND 200 
AND TIMESTAMP IN ( 
  TIMESTAMP 29-04-2015,
  TIMESTAMP 20-07-2018,
  TIMESTAMP 13-03-2024
);

