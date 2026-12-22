SELECT line_code, line_name, ROUND(AVG(punctuality_pct), 2) AS avg_punctuality, COUNT(*) AS months
FROM punctuality
GROUP BY line_code, line_name
ORDER BY avg_punctuality ASC;

SELECT line_code,
  MIN(punctuality_pct) AS worst_pct, arg_min(month, punctuality_pct) AS worst_month,
  MAX(punctuality_pct) AS best_pct, arg_max(month, punctuality_pct) AS best_month
FROM punctuality
GROUP BY line_code
ORDER BY worst_pct;

SELECT EXTRACT(MONTH FROM "month") AS month_number, ROUND(AVG(punctuality_pct), 2) AS avg_punctuality
FROM punctuality
WHERE period <> 'COVID'
GROUP BY 1
ORDER BY 1;

SELECT line_code, period, ROUND(AVG(punctuality_pct), 2) AS avg_punctuality
FROM punctuality
GROUP BY line_code, period
ORDER BY line_code, period;