/*
===============================================================================
File: 00_create_analytics_schema.sql
Layer: Analytics

Purpose:
Creates the analytics schema used for analytical views and KPI queries.

Reason:
Separates reporting logic from warehouse tables.

Example objects stored here:
    analytics.vw_city_pollution_trends
    analytics.vw_current_air_quality
===============================================================================
*/

USE IndiaAQIDB;
GO

-- create schema only if it does not exist
IF NOT EXISTS (
    SELECT *
    FROM sys.schemas
    WHERE name = 'analytics'
)
BEGIN
    EXEC('CREATE SCHEMA analytics');
END

GO