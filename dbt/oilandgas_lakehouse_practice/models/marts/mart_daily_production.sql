{# 
  Incremental daily production mart (Databricks + Delta)

  Why these configs?
  - materialized='incremental'  → builds once, then MERGEs only new/changed days
  - unique_key=['prod_day','well_id'] → row identity for MERGE
  - incremental_strategy='merge' → default for dbt-databricks; stated explicitly
  - on_schema_change='sync_all_columns' → adds new columns automatically on future runs
  - partition_by=['prod_day']   → partitions by date (pruning-friendly)
  - (Optional) zorder_by        → Databricks-only optimization; uncomment if desired
#}

{{ config(
    materialized='incremental',
    incremental_strategy='merge',
    unique_key=['prod_day','well_id'],
    on_schema_change='sync_all_columns',
    partition_by=['prod_day']
    
) }}

with base as (
  select *
  from {{ ref('core_readings_with_meta') }}

  {% if is_incremental() %}
    -- Rebuild from the last produced day to handle re-runs idempotently
    where to_date(ts_utc) >= (
      select coalesce(max(prod_day), to_date('1900-01-01')) from {{ this }}
    )
    -- If you expect late-arriving corrections, consider a 3-day backstop:
    -- where to_date(ts_utc) >= date_sub(
    --   (select coalesce(max(prod_day), to_date('1900-01-01')) from {{ this }}),
    --   3
    -- )
  {% endif %}
)

select
  to_date(ts_utc)                 as prod_day,
  well_id,
  field,
  operator,
  sum(oil_bbl)                    as oil_bbl,
  sum(gas_mcf)                    as gas_mcf,
  sum(water_bbl)                  as water_bbl,
  sum(is_downtime)                as downtime_hours
from base
group by 1,2,3,4
