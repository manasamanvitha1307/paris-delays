SELECT month, hot_days, avg_temp
FROM weather_monthly
WHERE hot_days >= 5
ORDER BY month;

SELECT p.line_code,
  ROUND(AVG(p.punctuality_pct) FILTER (WHERE w.hot_days >= 5), 2) AS hot_summer_months,
  ROUND(AVG(p.punctuality_pct) FILTER (WHERE w.hot_days < 5), 2) AS other_summer_months,
  COUNT(*) FILTER (WHERE w.hot_days >= 5) AS n_hot_months
FROM punctuality p
JOIN weather_monthly w ON p.month = w.month
WHERE p.period <> 'COVID'
  AND EXTRACT(MONTH FROM p.month) IN (6, 7, 8, 9)
  AND NOT (p.month BETWEEN DATE '2022-07-01' AND DATE '2022-09-01')
GROUP BY p.line_code
ORDER BY p.line_code;