/*
file: 02_check_null_values.sql
description:
checks null values in critical columns
*/

use IndiaAQIDB;
go

select *
from dbo.daily_aqi_typed
where
    city is null
    or aqi_date is null
    or aqi is null;