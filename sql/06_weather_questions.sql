SELECT hot_days, COUNT(*) AS months
FROM weather_monthly
GROUP BY hot_days
ORDER BY hot_days;

WITH base AS (
  SELECT p.line_code, p.month, p.punctuality_pct, w.avg_temp, w.total_rain_mm
  FROM punctuality p
  JOIN weather_monthly w ON p.month = w.month
  WHERE p.period <> 'COVID'
),
anomalies AS (
  SELECT line_code, month,
    punctuality_pct - AVG(punctuality_pct) OVER (PARTITION BY line_code, EXTRACT(MONTH FROM month)) AS punct_vs_usual,
    avg_temp - AVG(avg_temp) OVER (PARTITION BY line_code, EXTRACT(MONTH FROM month)) AS temp_vs_usual,
    total_rain_mm - AVG(total_rain_mm) OVER (PARTITION BY line_code, EXTRACT(MONTH FROM month)) AS rain_vs_usual
  FROM base
)
SELECT line_code,
  ROUND(corr(punct_vs_usual, temp_vs_usual), 2) AS corr_temp,
  ROUND(corr(punct_vs_usual, rain_vs_usual), 2) AS corr_rain,
  COUNT(*) AS months
FROM anomalies
GROUP BY line_code
ORDER BY corr_temp;

SELECT p.line_code,
  ROUND(AVG(p.punctuality_pct) FILTER (WHERE w.hot_days >= 5), 2) AS hot_summer_months,
  ROUND(AVG(p.punctuality_pct) FILTER (WHERE w.hot_days < 5), 2) AS other_summer_months,
  COUNT(*) FILTER (WHERE w.hot_days >= 5) AS n_hot_months
FROM punctuality p
JOIN weather_monthly w ON p.month = w.month
WHERE p.period <> 'COVID' AND EXTRACT(MONTH FROM p.month) IN (6, 7, 8, 9)
GROUP BY p.line_code
ORDER BY p.line_code;