"""
File: fetch_air_quality.py
Path: scripts/api/fetch_air_quality.py

Description
-----------
Fetches real-time air pollution data from the OpenWeatherMap Air Pollution API
for configured cities and loads it into the SQL Server staging table.

API Source:
https://openweathermap.org/api/air-pollution

Security
--------
API key and database credentials are NOT hardcoded.
They are loaded from the environment file: config/secrets.env

Target Table
------------
dbo.api_air_quality_staging

Process
-------
1. Read API configuration
2. Read city coordinates from database
3. Call OpenWeatherMap API for each city
4. Extract pollutant metrics
5. Insert records into SQL staging table
"""

import requests
import pyodbc
import os
from dotenv import load_dotenv
from datetime import datetime


# ---------------------------------------------------------
# Load environment variables
# ---------------------------------------------------------

load_dotenv("config/secrets.env")

API_KEY = os.getenv("OPENWEATHER_API_KEY")
SQL_SERVER = os.getenv("SQL_SERVER")
SQL_DATABASE = os.getenv("SQL_DATABASE")


# ---------------------------------------------------------
# Establish SQL Server connection
# ---------------------------------------------------------

conn = pyodbc.connect(
    f"DRIVER={{ODBC Driver 17 for SQL Server}};"
    f"SERVER={SQL_SERVER};"
    f"DATABASE={SQL_DATABASE};"
    "Trusted_Connection=yes;"
)

cursor = conn.cursor()


# ---------------------------------------------------------
# Get city coordinates
# ---------------------------------------------------------

cursor.execute("""
SELECT
    city_id,
    city_name,
    latitude,
    longitude
FROM dbo.city_coordinates
""")

cities = cursor.fetchall()


# ---------------------------------------------------------
# API base URL
# ---------------------------------------------------------

BASE_URL = "http://api.openweathermap.org/data/2.5/air_pollution"


# ---------------------------------------------------------
# Fetch and insert air quality data
# ---------------------------------------------------------

for city in cities:

    city_id = city.city_id
    city_name = city.city_name
    lat = city.latitude
    lon = city.longitude

    url = f"{BASE_URL}?lat={lat}&lon={lon}&appid={API_KEY}"

    response = requests.get(url)

    if response.status_code != 200:
        print(f"API error for {city_name}")
        continue

    data = response.json()

    pollution = data["list"][0]
    components = pollution["components"]

    aqi = pollution["main"]["aqi"]
    pm2_5 = components.get("pm2_5")
    pm10 = components.get("pm10")
    no2 = components.get("no2")
    so2 = components.get("so2")
    co = components.get("co")
    o3 = components.get("o3")

    from datetime import datetime, UTC
    api_timestamp = datetime.fromtimestamp(pollution["dt"], UTC)


    # -----------------------------------------------------
    # Insert into staging table
    # -----------------------------------------------------

    cursor.execute("""
    INSERT INTO dbo.api_air_quality_staging
    (
        city_id,
        city_name,
        latitude,
        longitude,
        aqi,
        pm2_5,
        pm10,
        no2,
        so2,
        co,
        o3,
        api_timestamp,
        ingestion_time
    )
    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, GETDATE())
    """,
    city_id,
    city_name,
    lat,
    lon,
    aqi,
    pm2_5,
    pm10,
    no2,
    so2,
    co,
    o3,
    api_timestamp
    )

    print(f"Inserted API data for {city_name}")


# ---------------------------------------------------------
# Commit and close connection
# ---------------------------------------------------------

conn.commit()
cursor.close()
conn.close()

print("API ingestion completed successfully.")

# Execute: python scripts/api/fetch_air_quality.py