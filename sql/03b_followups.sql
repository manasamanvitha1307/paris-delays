SELECT line_code,
  ROUND(AVG(punctuality_pct) FILTER (WHERE period = 'pre-COVID'), 2) AS pre_covid,
  ROUND(AVG(punctuality_pct) FILTER (WHERE period = 'COVID'), 2) AS covid,
  ROUND(AVG(punctuality_pct) FILTER (WHERE period = 'recent'), 2) AS recent,
  ROUND(AVG(punctuality_pct) FILTER (WHERE period = 'recent')
      - AVG(punctuality_pct) FILTER (WHERE period = 'pre-COVID'), 2) AS change_vs_2019
FROM punctuality
GROUP BY line_code
ORDER BY change_vs_2019;

SELECT month, punctuality_pct
FROM punctuality
WHERE line_code = 'U' AND month BETWEEN DATE '2021-10-01' AND DATE '2022-12-01'
ORDER BY month;