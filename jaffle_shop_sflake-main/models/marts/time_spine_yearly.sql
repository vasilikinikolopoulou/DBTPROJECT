{{
    config(
        materialized="table",
    )
}}
with
    years as (
        {{
            dbt_utils.date_spine(
                "year",
                "to_date('01/01/2000','mm/dd/yyyy')",
                "to_date('01/01/2030','mm/dd/yyyy')",
            )
        }}
    ),
    final as (select cast(date_year as date) as date_year from years)
select *
from final
