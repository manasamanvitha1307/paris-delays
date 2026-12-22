SELECT
  ROUND(AVG(punctuality_pct), 2) AS recent_all_months,
  ROUND(AVG(punctuality_pct) FILTER (
    WHERE month NOT BETWEEN DATE '2022-07-01' AND DATE '2022-09-01'), 2) AS recent_without_jul_sep_2022
FROM punctuality
WHERE line_code = 'U' AND period = 'recent';