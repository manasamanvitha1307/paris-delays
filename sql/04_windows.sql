-- 1. Change vs previous row (month) for each line
SELECT line_code, month, punctuality_pct,
  ROUND(punctuality_pct - LAG(punctuality_pct) OVER (PARTITION BY line_code ORDER BY month), 2) AS change_vs_prev
FROM punctuality
ORDER BY line_code, month
LIMIT 30;

-- 2. The 10 biggest month-to-month drops
WITH changes AS (
  SELECT line_code, month, punctuality_pct,
    punctuality_pct - LAG(punctuality_pct) OVER (PARTITION BY line_code ORDER BY month) AS change_vs_prev
  FROM punctuality
)
SELECT line_code, month, ROUND(punctuality_pct, 2) AS punctuality_pct, ROUND(change_vs_prev, 2) AS change_vs_prev
FROM changes
WHERE change_vs_prev IS NOT NULL
ORDER BY change_vs_prev ASC
LIMIT 10;

-- 3. Rolling 12-month average (date-based, so missing months don't distort it)
SELECT line_code, month, punctuality_pct,
  ROUND(AVG(punctuality_pct) OVER (
    PARTITION BY line_code ORDER BY month
    RANGE BETWEEN INTERVAL 11 MONTHS PRECEDING AND CURRENT ROW), 2) AS rolling_12m
FROM punctuality
WHERE line_code = 'B'
ORDER BY month;

-- 4. Rank the lines within each year
WITH yearly AS (
  SELECT EXTRACT(YEAR FROM month) AS year, line_code, ROUND(AVG(punctuality_pct), 2) AS avg_pct
  FROM punctuality
  GROUP BY 1, 2
)
SELECT year, line_code, avg_pct,
  RANK() OVER (PARTITION BY year ORDER BY avg_pct DESC) AS rank_in_year
FROM yearly
ORDER BY year, rank_in_year;