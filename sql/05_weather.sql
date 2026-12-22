CREATE OR REPLACE TABLE weather_daily AS
SELECT CAST(time AS DATE) AS day,
  temperature_2m_max AS temp_max,
  temperature_2m_min AS temp_min,
  precipitation_sum AS rain_mm,
  wind_gusts_10m_max AS gust_max
FROM read_csv_auto('data/paris_weather_daily.csv');

CREATE OR REPLACE TABLE weather_monthly AS
SELECT CAST(DATE_TRUNC('month', day) AS DATE) AS month,
  COUNT(*) AS days_in_month,
  COUNT(*) FILTER (WHERE temp_max >= 30) AS hot_days,
  COUNT(*) FILTER (WHERE temp_min <= 0) AS freezing_days,
  COUNT(*) FILTER (WHERE rain_mm >= 1) AS rainy_days,
  ROUND(SUM(rain_mm), 1) AS total_rain_mm,
  ROUND(MAX(gust_max), 1) AS max_gust,
  ROUND(AVG((temp_max + temp_min) / 2), 1) AS avg_temp
FROM weather_daily
GROUP BY 1;

SELECT COUNT(*) AS months, MIN(month) AS first_month, MAX(month) AS last_month FROM weather_monthly;

SELECT COUNT(*) AS punctuality_rows_without_weather
FROM punctuality p
LEFT JOIN weather_monthly w ON p.month = w.month
WHERE w.month IS NULL;

SELECT * FROM weather_monthly ORDER BY month DESC LIMIT 6;