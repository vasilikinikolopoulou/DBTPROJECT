{{
    config(
        materialized="table",
    )
}}
with
    months as (
        {{
            dbt_utils.date_spine(
                "month",
                "to_date('01/01/2000','mm/dd/yyyy')",
                "to_date('01/01/2030','mm/dd/yyyy')",
            )
        }}
    ),
    final as (select cast(date_month as date) as date_month from months)
select *
from final
