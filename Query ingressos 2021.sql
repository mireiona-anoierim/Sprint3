-- 5 dies amb més ingressos de l'any 2021

SELECT
  DATE(timestamp) AS dia,
  SUM(amount) AS ingressos_totals
FROM `sprint3-516309.sprint3_bronze.transactions_raw`
WHERE timestamp >= TIMESTAMP('2021-01-01 00:00:00')
  AND timestamp < TIMESTAMP('2022-01-01 00:00:00')
GROUP BY dia
ORDER BY ingressos_totals DESC
LIMIT 5;