{% docs platform_overview %}

# Oil & Gas Lakehouse — Overview

**Bronze** holds raw Delta tables from CSVs (or Fivetran in prod).  
**Staging** standardizes types.  
**Core** enriches with well metadata and flags downtime.  
**Marts** expose daily aggregates and top-10 wells for BI.

Key quality gates:
- `stg_wells.well_id` is unique and not null
- `stg_well_readings.well_id` has a relationships test to `stg_wells`
- `mart_daily_production.prod_day` not null

{% enddocs %}
