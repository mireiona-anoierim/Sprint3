CREATE OR REPLACE TABLE
  `sprint3-516309`.`sprint3_silver.users_combined` AS

SELECT
    id AS user_id, name, surname, phone, email, birth_date,
    country, city, postal_code, address, 'americans' AS origin
FROM  `sprint3-516309`.`sprint3_bronze.american_users_raw`

UNION ALL

SELECT
    id AS user_id, name, surname, phone, email, birth_date,
    country, city, postal_code, address, 'europeans' AS origin

FROM  `sprint3-516309`.`sprint3_bronze.european_users_raw`
;

SELECT distinct city, origin FROM `sprint3-516309.sprint3_silver.users_combined` order by city;

