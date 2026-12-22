CREATE OR REPLACE TABLE punctuality AS
SELECT
  CAST("Date" || '-01' AS DATE) AS month,
  "Service" AS service,
  "Ligne" AS line_code,
  "Nom de la ligne" AS line_name,
  "Taux de ponctualité" AS punctuality_pct,
  "Nombre de voyageurs à l'heure pour un voyageur en retard" AS on_time_per_late,
  CASE
    WHEN CAST("Date" || '-01' AS DATE) < DATE '2020-01-01' THEN 'pre-COVID'
    WHEN CAST("Date" || '-01' AS DATE) < DATE '2022-01-01' THEN 'COVID'
    ELSE 'recent'
  END AS period
FROM read_csv_auto('data/regularite-mensuelle-transilien.csv')
WHERE CAST("Date" || '-01' AS DATE) >= DATE '2019-01-01';

SELECT COUNT(*) AS row_count, MIN(month) AS first_month, MAX(month) AS last_month FROM punctuality;

SELECT line_code, COUNT(*) AS months FROM punctuality GROUP BY line_code ORDER BY months;

SELECT month, COUNT(*) AS lines_reported FROM punctuality GROUP BY month HAVING COUNT(*) < 13 ORDER BY month;

SELECT month, line_code, COUNT(*) AS copies FROM punctuality GROUP BY month, line_code HAVING COUNT(*) > 1;