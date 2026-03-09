# System Architecture

This document describes the **data pipeline architecture** and **data warehouse design** used in the *India Air Quality Monitor* project.

The system collects pollution data from multiple sources, performs validation and transformation, and loads the processed data into a **SQL Server dimensional data warehouse** designed for analytical querying.

---

## Architecture Overview

The project follows a layered **ETL (Extract → Transform → Load) pipeline architecture**.

```
Data Sources
│
├── Historical AQI CSV Datasets
└── OpenWeatherMap Air Pollution API
        │
        ▼
   Data Ingestion (Python)
        │
        ▼
     Staging Layer
        │
        ▼
 Data Quality Validation
        │
        ▼
   Data Transformation
        │
        ▼
 Star Schema Data Warehouse
        │
        ▼
   Analytical SQL Queries
```

Each stage isolates a specific responsibility, keeping the pipeline **modular, maintainable, and scalable**.

---

## Data Sources

### Historical Pollution Data

Historical air quality datasets are stored in **CSV format** and contain daily pollution measurements for major Indian cities.

Cities included:

- Bangalore  
- Chennai  
- Delhi  
- Hyderabad  
- Mumbai  

These datasets provide historical context for **long-term pollution trend analysis**.

---

### Real-Time API Data

Current pollution measurements are retrieved using the **OpenWeatherMap Air Pollution API**.

Python scripts handle:

- API requests
- Retrieval of pollution metrics
- Structuring the API response
- Preparing data for database ingestion

This allows the system to combine **historical and real-time environmental data for unified analysis**.

---

## ETL Pipeline

The pipeline consists of three primary stages.

### 1. Extract

Data is collected from:

- Historical CSV pollution datasets
- OpenWeatherMap Air Pollution API

The extracted data is stored before further processing.

---

### 2. Transform

Raw datasets are cleaned and prepared for analytical usage.

Key transformation steps include:

- Standardizing pollutant measurements
- Normalizing data types
- Handling missing values
- Structuring records for dimensional modeling

---

### 3. Load

The processed data is loaded into the **SQL Server data warehouse**, where it becomes available for analytical queries.

---

## Pipeline Layers

### Staging Layer

The **staging layer** stores raw data exactly as received from source systems.

Purpose:

- Preserve original source data
- Separate ingestion from transformation
- Enable debugging and validation

Staging tables act as the **initial landing zone** for the pipeline.

---

### Data Quality Validation

Before transformation, validation checks ensure data reliability.

Examples include:

- Null value detection
- Duplicate record checks
- Pollutant measurement validation
- Schema consistency checks

These checks prevent **invalid or corrupted data** from entering the warehouse.

---

### Transformation Layer

During transformation, the data is cleaned and structured for analytical storage.

Key operations include:

- Data type conversion
- Standardization of pollutant measurements
- Structuring records for warehouse tables
- Preparing relationships between fact and dimension tables

---

## Data Warehouse Design

The warehouse uses a **Star Schema**, a common modeling pattern for analytical databases.

This structure separates **descriptive attributes (dimensions)** from **quantitative measurements (facts)**, enabling efficient aggregations and queries.

---

## Dimension Tables

### dim_city

Stores city-level attributes.

Example fields:

- city_id  
- city_name  

This table enables **location-based analysis**.

---

### dim_date

Calendar dimension used for time-based analysis.

Example fields:

- date_id  
- full_date  
- month  
- quarter  
- year  
- season  

This table enables **temporal trend analysis**.

---

## Fact Table

### fact_air_quality

Stores pollution measurements for each city and date.

**Table Grain**

> One record per city per day

Example fields:

- city_id  
- date_id  
- AQI  
- PM2.5  
- PM10  
- NO2  
- SO2  
- CO  
- O3  

The fact table links to dimension tables using **foreign keys**, enabling flexible analytical queries.

---

## Star Schema Diagram

```
        +-------------+
        |  DIM_CITY   |
        |-------------|
        | city_id PK  |
        | city_name   |
        +-------------+
               |
               |
               v
      +---------------------+
      |   FACT_AIR_QUALITY  |
      |---------------------|
      | city_id   FK        |
      | date_id   FK        |
      | AQI                 |
      | PM2.5               |
      | PM10                |
      | NO2                 |
      | SO2                 |
      | CO                  |
      | O3                  |
      +---------------------+
               ^
               |
               |
        +-------------+
        |  DIM_DATE   |
        |-------------|
        | date_id PK  |
        | full_date   |
        | month       |
        | quarter     |
        | year        |
        +-------------+
```

The **fact table** stores pollution measurements, while the **dimension tables** provide descriptive attributes for cities and time periods.  
This structure allows efficient aggregation and flexible analytical queries.

---

## Analytical Layer

The data warehouse supports SQL queries that generate environmental insights.

Example analyses include:

- Most polluted cities
- Dominant pollutant by location
- Yearly AQI trends
- Seasonal pollution patterns
- Pollution variability across cities

These analyses demonstrate how the warehouse supports **trend analysis and comparative environmental studies**.

---

## Architectural Benefits

This architecture provides several advantages:

- Clear separation of ingestion, validation, and transformation
- Structured dimensional model for analytical workloads
- Integration of multiple data sources
- Scalable design for future expansion

The overall structure reflects **common data engineering patterns used in production data pipelines**.