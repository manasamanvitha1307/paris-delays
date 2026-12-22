SELECT * FROM read_csv_auto('data/regularite-mensuelle-transilien.csv') LIMIT 10;

SELECT MIN("Date") AS first_date, MAX("Date") AS last_date, COUNT(*) AS row_count
FROM read_csv_auto('data/regularite-mensuelle-transilien.csv');

SELECT MIN("Taux de ponctualité") AS lowest, MAX("Taux de ponctualité") AS highest
FROM read_csv_auto('data/regularite-mensuelle-transilien.csv');

SELECT DISTINCT "Service", "Ligne", "Nom de la ligne"
FROM read_csv_auto('data/regularite-mensuelle-transilien.csv')
ORDER BY 1, 2;