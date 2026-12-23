{# Business statement:
Show one row per customer with how many orders they have placed,
the total amount they have actually paid, their first and most recent order dates,
and a simple customer_segment label (New, Returning, or No Orders).
#}

{{
    config(
        materialized='ephemeral'
    )
}}

with customer_orders as (
    select
        customer_id,
        count(order_id) as total_orders,
        sum(total_paid_amount) as total_paid_amount,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date
    from {{ ref('silver_orders_enriched') }}
    group by customer_id
)

select
    c.customer_id,
    c.customer_name,
    c.email,
    c.region,
    coalesce(co.total_orders, 0) as total_orders,
    coalesce(co.total_paid_amount, 0) as total_paid_amount,
    co.first_order_date,
    co.last_order_date,
    case
        when coalesce(co.total_orders, 0) >= 2 then 'Returning'
        when coalesce(co.total_orders, 0) = 1 then 'New'
        else 'No Orders'
    end as customer_segment
from {{ ref('bronze_customers') }} c
left join customer_orders co
    on c.customer_id = co.customer_id