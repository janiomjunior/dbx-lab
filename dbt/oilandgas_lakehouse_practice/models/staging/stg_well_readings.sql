-- Purpose: standardize types + timestamp parsing for readings
-- Input : source('bronze','well_readings_hourly')
-- Output: stg.stg_well_readings

select 
to_timestamp(timestamp_utc) as ts_utc,
cast(well_id as string) as well_id,
cast(oil_bbl as double) as oil_bbl,
cast(gas_mcf as double) as gas_mcf,
cast(water_bbl as double) as water_bbl
from {{ source('bronze','well_readings_hourly') }}