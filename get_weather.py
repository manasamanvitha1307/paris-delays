import requests
import pandas as pd

url = "https://archive-api.open-meteo.com/v1/archive"
params = {
    "latitude": 48.85,
    "longitude": 2.35,
    "start_date": "2019-01-01",
    "end_date": "2026-11-30",
    "daily": "temperature_2m_max,temperature_2m_min,precipitation_sum,wind_gusts_10m_max",
    "timezone": "Europe/Paris",
}

response = requests.get(url, params=params, timeout=60)
response.raise_for_status()

df = pd.DataFrame(response.json()["daily"])
df.to_csv("data/paris_weather_daily.csv", index=False)
print(df.shape)
print(df.head())
print(df.tail())