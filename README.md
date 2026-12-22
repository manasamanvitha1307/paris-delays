# Paris RER and Transilien punctuality, 2019 to 2026

**Result:** Since 2019, the least punctual RER lines (B, C and D) have not improved, while most Transilien train lines gained 2 to 3.7 points. Hot summer months also go with lower punctuality (about 1.8 points on average across the 13 lines), while rain shows no clear link.

## Project Overview

This project analyses monthly punctuality data from the Paris RER and Transilien railway network to identify which lines are least reliable, how punctuality has changed since 2019, seasonal patterns and possible weather-related effects.

## Research Questions

### Q1. Railway Line Performance
Which Transilien and RER lines have the lowest punctuality rates? Have these lines recovered or improved compared with 2019?

### Q2. Monthly Performance
Which months of the year have the worst railway punctuality?

### Q3. Weather Impact
Do hot, cold or rainy months experience lower railway punctuality?

## Key Findings

- **RER B is the least punctual line**, averaging 84.41% over 91 months, followed by RER D (86.15%) and RER A (87.84%). Line H is the most punctual (94.78%).
- **Compared with 2019**, Transilien lines R (+3.65 points), N (+2.50), P (+2.49), K (+2.43) and J (+2.34) improved most, while RER B, C and D are flat (within 0.11 points). In 2026 (January to November) RER D averages 81.72%, the lowest of all 13 lines.
- **August is the best month** (93.2% average) and **November the worst** (88.54%), with the COVID years excluded.
- **Hot summer months are less punctual.** In the 8 hot months from June to September (5 or more days at 30°C or above), all 13 lines are less punctual than in other summer months, by 0.6 to 3.4 points and about 1.8 points on average. The gap is largest for lines J (-3.38), A (-2.88), D (-2.76) and R (-2.75).
- **Warmer-than-usual months go with lower-than-usual punctuality on all 13 lines**, but the link is clear only for RER D (correlation -0.39) and borderline for RER A (-0.25). **Rain shows no clear link** (correlations between -0.14 and 0.25).

## Data Source

Monthly passenger punctuality ("Taux de ponctualité") by line, from [Régularité mensuelle Transilien](https://www.data.gouv.fr/datasets/regularite-mensuelle-transilien-1) on data.gouv.fr (Région Île-de-France, SNCF Voyageurs, ODbL licence). Downloaded on 19 December 2026.

I use January 2019 to November 2026: 1,177 rows covering 13 lines (RER A to E and Transilien H, J, K, L, N, P, R, U).

Weather: daily maximum and minimum temperature, precipitation and maximum wind gusts for central Paris (latitude 48.85, longitude 2.35) from the [Open-Meteo Historical Weather API](https://open-meteo.com/en/docs/historical-weather-api), downloaded on 21 December 2026. Weather data by [Open-Meteo.com](https://open-meteo.com/).

## Dashboard

Built in Power BI from the exported tables in `data/`. The line filter drives the time series.

![Dashboard overview](images/00_dashboard.png)

**All 13 lines at once.** The deep plunge in mid-2022 is line U, which I could not explain from the data.

![All 13 lines](images/04_all_lines.png)

**RER B (worst) against line H (best).** The gap never closes once in eight years.

![RER B vs line H](images/01_punctuality_b_vs_h.png)

**All 13 lines ranked by average punctuality.** Four of the five RER lines sit in the bottom four.

![Average punctuality by line](images/02_ranking.png)

**Hot summer months against other summer months.** Every line is worse when it's hot, by 1.8 points on average.

![Hot month penalty](images/03_hot_months.png)

The report file is `powerbi/paris_delays.pbix`.

## Data Notes

1. No data for any line in December 2019 and January 2020 (national strike, as documented by the dataset), and in April 2020 and May 2020 (reason not documented in the dataset, possibly the first COVID lockdown).
2. Line U has no data for January to June 2022.
3. Missing months are left empty, not filled in.
4. Line U fell to 44.9% in July 2022, then 63.3% and 74.0% in the next two months. I did not find the cause: IDFM's summer 2022 works review does not mention line U closures in the part I read. Without those three months its recent average is 93.77%, against 95.14% in 2019.
5. Five lines (A, J, L, N, P) have their worst month in November 2023, and line K had a large drop that month. Transilien's [November 2023 punctuality page](https://www.transilien.com/fr/premieres-lignes/prl-ponctualite-novembre-2023) names Storm Ciaran as the main incident, affecting all lines (1,863,397 travellers impacted). This is a likely explanation, not something my data proves.
6. As a check, my June 2026 RER D figure (77.29%) matches the figure in IDFM's published bulletin (77.3%).
7. A "hot month" means 5 or more days with a maximum temperature of 30°C or above. Only 12 of the 95 months qualify.

## Method

- Loaded and cleaned the CSV with DuckDB and SQL, keeping January 2019 onwards.
- Split the data into three periods: pre-COVID (2019), COVID (2020 to 2021) and recent (2022 onwards).
- Checked for duplicates and missing months.
- Analysed with GROUP BY, FILTER, LAG, RANK and a 12-month rolling average.
- Downloaded daily weather with Python (requests and pandas) and summarised it by month in SQL: hot days (30°C or above), freezing days (0°C or below), rainy days (1 mm or more), total rain, maximum gust and average temperature.
- Joined the weather to punctuality by month and checked that every punctuality row matched.
- Tested the weather link in two ways: (1) the correlation between how far a month's temperature or rain is from the usual for that calendar month and how far a line's punctuality is from its usual for that month, which removes the seasonal effect; (2) the average punctuality in hot against other summer months (June to September), leaving out the COVID years and July to September 2022.

All queries are in the `sql` folder and run with `python run_sql.py sql/<file>.sql`.

## Tools and Technologies

- Python (requests, pandas)
- DuckDB
- SQL
- Open-Meteo API
- Excel (to inspect the raw file)

## Limitations

- The data is monthly and weighted by passengers, by line. It cannot show hours or weekdays.
- It covers RER and Transilien only. The metro is not included.
- The 2019 baseline has 11 months (no December), while later periods cover full years.
- Weather comes from one point in central Paris, while the lines run across the whole Île-de-France region. Monthly weather summaries can also hide single bad days.
- The hot-month comparison rests on only 8 months, and 3 of them are in 2026, a year when some lines (RER D in particular) were weak whatever the weather. I left out July to September 2022 because line U's extreme months that summer distort the result: with them included, line U's hot-month gap grows from about 1.6 to 7.9 points.
- Differences between lines and periods show patterns, not causes. The 13 lines share the same months and the same weather, so they are not 13 independent tests.

## Next Steps


- Find the cause of line U's summer 2022 drop in IDFM's monthly bulletins.
- Add the metro from IDFM's monthly punctuality bulletins.