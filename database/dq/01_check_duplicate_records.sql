/*
file: 01_check_duplicate_records.sql
description:
detects duplicate city + date records
*/

use IndiaAQIDB;
go

select
    city,
    aqi_date,
    count(*) as duplicate_count
from dbo.daily_aqi_typed
group by city, aqi_date
having count(*) > 1;