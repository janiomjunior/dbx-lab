-- Purpose: basic type hygiene + rename columns if needed
-- Input : source('bronze','wells')
-- Output: stg.stg_wells

select 
    cast(well_id as string) as well_id,
    cast (field as string) as field,
    cast(operator as string) as operator,
    cast(lat as double) as lat,
    cast(lon as double) as lon,
    cast(status as string) as status
from{{ source('bronze','wells') }}