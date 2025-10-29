-- Purpose: top-10 wells per day by oil production
-- Input : marts.mart_daily_production
-- Output: marts.mart_top10_wells_by_oil

with d as (
    select * from {{ ref('mart_daily_production') }}
),
ranked as (
    select
        prod_day,
        well_id,
        oil_bbl,
        dense_rank() over (partition by prod_day order by oil_bbl desc) as oil_rank
        from d
)
select *
from ranked
where oil_rank <=10