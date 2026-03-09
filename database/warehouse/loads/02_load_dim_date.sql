/*
=============================================================
file: 02_load_dim_date.sql
layer: warehouse - dimension
table: dbo.dim_date

description:
loads the date dimension from the typed air quality dataset.

source table:
    dbo.daily_aqi_typed

logic:
- extract distinct dates from typed dataset
- derive calendar attributes (year, month, day, quarter)
- insert only new dates that do not already exist
- script is idempotent and safe to run multiple times
=============================================================
*/

use IndiaAQIDB;
go


insert into dbo.dim_date
(
    full_date,
    year_num,
    month_num,
    day_num,
    month_name,
    quarter_num
)

select distinct
    t.aqi_date,
    year(t.aqi_date),
    month(t.aqi_date),
    day(t.aqi_date),
    datename(month, t.aqi_date),
    datepart(quarter, t.aqi_date)

from dbo.daily_aqi_typed t
left join dbo.dim_date d
    on t.aqi_date = d.full_date
where d.full_date is null;

/* ==========================================================
   verification
   ========================================================== */

-- total rows in dim_date
select count(*) as total_dates
from dbo.dim_date;

-- check date range
select
    min(full_date) as earliest_date,
    max(full_date) as latest_date
from dbo.dim_date;

-- preview sample
select top 10 *
from dbo.dim_date
order by full_date;




go