select
    {{ ref('fct_orders' )}}.order_id,
    sum({{ ref('stg_payments' )}}.amount) as total_amount
from {{ ref('fct_orders' )}}, {{ ref('stg_payments' )}}
where {{ ref('fct_orders' )}}.order_id = {{ ref('stg_payments' )}}.order_id
group by {{ ref('fct_orders' )}}.order_id
having not(sum({{ ref('stg_payments' )}}.amount) >= 0)