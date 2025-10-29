-- Purpose: enrich readings with well metadata + add simple quality flag
-- Inputs : stg.stg_well_readings, stg.stg_wells
-- Output : core.core_readings_with_meta

with r as (
    select * from {{ ref('stg_well_readings') }}
),
 w as (
    select * from {{ ref('stg_wells') }}
)
select 
r.ts_utc,
r.well_id,
w.field,
w.operator,
r.oil_bbl,
r.gas_mcf,
r.water_bbl,
case
    when (r.oil_bbl = 0 and r.gas_mcf = 0 and r.water_bbl = 0) then 1
    else 0
end as is_downtime
from r
left join w using (well_id)