/*
=
File: 01_load_dim_city.sql
Layer: Warehouse - Dimension
Table: dbo.dim_city

Load cities into dim_city.

Source table:
    dbo.daily_aqi_typed

Logic:
- take distinct cities from typed dataset
- insert only those cities that are not already present
- script is safe to run multiple times
*/

use IndiaAQIDB;
go


-- insert new cities
insert into dbo.dim_city (city_name)

select distinct t.city
from dbo.daily_aqi_typed t
left join dbo.dim_city d
    on t.city = d.city_name
where d.city_name is null;

go


-- quick verification
select
    city_id,
    city_name,
    created_at
from dbo.dim_city
order by city_name;

go


--delete from dbo.dim_city;

--dbcc checkident ('dbo.dim_city', reseed, 0);