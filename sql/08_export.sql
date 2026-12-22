COPY (
  SELECT p.month, p.service, p.line_code, p.line_name, p.punctuality_pct, p.period,
    w.avg_temp, w.hot_days, w.freezing_days, w.rainy_days, w.total_rain_mm, w.max_gust
  FROM punctuality p
  JOIN weather_monthly w ON p.month = w.month
  ORDER BY p.line_code, p.month
) TO 'data/export_monthly.csv' (HEADER, DELIMITER ',');

COPY (
  SELECT line_code, line_name, service,
    ROUND(AVG(punctuality_pct), 2) AS avg_all,
    ROUND(AVG(punctuality_pct) FILTER (WHERE period = 'pre-COVID'), 2) AS pre_covid,
    ROUND(AVG(punctuality_pct) FILTER (WHERE period = 'COVID'), 2) AS covid,
    ROUND(AVG(punctuality_pct) FILTER (WHERE period = 'recent'), 2) AS recent,
    ROUND(AVG(punctuality_pct) FILTER (WHERE period = 'recent')
        - AVG(punctuality_pct) FILTER (WHERE period = 'pre-COVID'), 2) AS change_vs_2019
  FROM punctuality
  GROUP BY line_code, line_name, service
  ORDER BY avg_all
) TO 'data/export_line_summary.csv' (HEADER, DELIMITER ',');

COPY (
  SELECT p.line_code,
    ROUND(AVG(p.punctuality_pct) FILTER (WHERE w.hot_days >= 5), 2) AS hot_summer_months,
    ROUND(AVG(p.punctuality_pct) FILTER (WHERE w.hot_days < 5), 2) AS other_summer_months,
    ROUND(AVG(p.punctuality_pct) FILTER (WHERE w.hot_days >= 5)
        - AVG(p.punctuality_pct) FILTER (WHERE w.hot_days < 5), 2) AS difference,
    COUNT(*) FILTER (WHERE w.hot_days >= 5) AS n_hot_months
  FROM punctuality p
  JOIN weather_monthly w ON p.month = w.month
  WHERE p.period <> 'COVID'
    AND EXTRACT(MONTH FROM p.month) IN (6, 7, 8, 9)
    AND NOT (p.month BETWEEN DATE '2022-07-01' AND DATE '2022-09-01')
  GROUP BY p.line_code
  ORDER BY difference
) TO 'data/export_hot_vs_other.csv' (HEADER, DELIMITER ',');