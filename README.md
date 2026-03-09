# India Air Quality Monitor

![Python](https://img.shields.io/badge/Python-ETL-blue)
![SQL Server](https://img.shields.io/badge/SQL%20Server-Database-red)
![API](https://img.shields.io/badge/OpenWeatherMap-API-orange)
![Architecture](https://img.shields.io/badge/Data%20Warehouse-Star%20Schema-green)

**India Air Quality Monitor** is an end-to-end **data engineering project** that builds an analytical platform for studying **air pollution trends across major Indian cities**.

The system integrates **historical AQI datasets (CSV)** with **real-time pollution data from the OpenWeatherMap Air Pollution API**, processes the data through a **Python-based ETL pipeline**, and stores the results in a **SQL Server Star Schema data warehouse** optimized for analytical queries.

---

# Project Highlights

- Built an **end-to-end ETL pipeline** integrating CSV datasets and API data  
- Designed a **SQL Server Star Schema data warehouse** for analytical workloads  
- Implemented **data quality validation checks** (duplicates, nulls, value ranges)  
- Integrated **real-time pollution data via OpenWeatherMap API**  
- Developed **analytical SQL queries (KPIs)** for pollution insights  

---

# Cities Covered

- Bangalore  
- Chennai  
- Delhi  
- Hyderabad  
- Mumbai  

---

# Data Sources

## Historical Data
- AQI datasets stored as **CSV files**
- Used for long-term pollution trend analysis

## Real-Time Data
- Retrieved from the **OpenWeatherMap Air Pollution API**
- Ingested using **Python scripts**

---

# Pollution Metrics

The dataset tracks major air quality indicators:

- **AQI (Air Quality Index)**
- **PM2.5**
- **PM10**
- **NO₂**
- **SO₂**
- **CO**
- **O₃**

---

# Tech Stack

| Layer          | Technology         |
|----------------|--------------------|
| Data Ingestion | Python             |
| External Data  | OpenWeatherMap API |
| Database       | SQL Server         |
| Query Language | T-SQL              |
| Architecture   | ETL Pipeline       |
| Data Modeling  | Star Schema        |

---

# Data Warehouse Design

The warehouse follows a **Star Schema** optimized for analytical workloads.

### Dimension Tables

- `dim_city`
- `dim_date`

### Fact Tables

- `fact_air_quality`
- `fact_air_quality_realtime`

The fact tables store pollution measurements, while dimension tables provide descriptive attributes for **cities and time periods**, enabling efficient aggregation and analytical queries.

---

# Analytical Queries (KPIs)

Example analyses supported by the warehouse:

- Most polluted cities
- Dominant pollutant by city
- Yearly AQI trends
- Seasonal pollution patterns
- Pollution variability across cities

These queries demonstrate how the warehouse supports **environmental trend analysis and comparative insights**.

---

# Skills Demonstrated

- End-to-end **ETL pipeline development**
- **API data ingestion** using Python
- **Data validation and quality checks**
- **Dimensional data modeling (Star Schema)**
- **SQL analytics and trend analysis**
- Designing a **modular data engineering architecture**

---

# Repository Structure

```
IndiaAirQualityMonitor
│
├── config/
│   └── secrets.env
│
├── data/
│   ├── raw/                 Raw AQI datasets
│   └── processed/           Processed datasets
│
├── database/
│   ├── setup/               Database initialization
│   ├── staging/             Staging tables and loads
│   ├── api/                 API ingestion tables
│   ├── dq/                  Data quality validation checks
│   ├── transformations/     Data transformation scripts
│   ├── warehouse/           Star schema tables
│   │   ├── dimensions/
│   │   ├── facts/
│   │   └── loads/
│   │
│   └── analytics/
│       ├── views/           Analytical views
│       └── kpis/            KPI queries
│
├── scripts/
│   └── api/
│       └── fetch_air_quality.py
│
├── ARCHITECTURE.md          System architecture documentation
└── README.md
```

---

# Documentation

Detailed system architecture and pipeline design are explained in:

`ARCHITECTURE.md`

---

# Future Improvements

- Automate pipeline scheduling using **Apache Airflow**
