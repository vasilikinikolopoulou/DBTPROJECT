select
    {{ ref('stg_orders' )}}.order_id,
    sum({{ ref('stg_payments' )}}.amount) as total_amount
from {{ ref('stg_orders' )}}, {{ ref('stg_payments' )}}
where {{ ref('stg_orders' )}}.order_id = {{ ref('stg_payments' )}}.order_id
group by {{ ref('stg_orders' )}}.order_id
having not(sum({{ ref('stg_payments' )}}.amount) >= 0)
