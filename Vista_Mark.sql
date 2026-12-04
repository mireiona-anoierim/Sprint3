CREATE OR REPLACE VIEW sprint3_gold.v_marketing_kpis AS
SELECT
    c.company_name AS nom_de_la_companyia,
    c.phone AS telefon,
    c.country AS pais_residencia,
     round(AVG(t.amount),2) AS mitjana_de_compra,
      CASE
        WHEN AVG(amount) > 260 THEN 'Premium'
        ELSE 'Standard'
        END AS client_tier,
FROM `sprint3-516309.sprint3_silver.companies_clean` c
LEFT JOIN `sprint3-516309.sprint3_silver.transactions_clean` t
    ON c.company_id = t.business_id
GROUP BY
    c.company_id,
    c.company_name,
    c.phone,
    c.country;


SELECT *
FROM sprint3_gold.v_marketing_kpis
ORDER BY client_tier, mitjana_de_compra DESC;
