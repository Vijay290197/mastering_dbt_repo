{# Business statement: "Leadership wants a daily dashboard showing how many orders were placed,
total order value, how much money was actually collected,
and the average order value (AOV) per day—so they can track revenue trends over time."
#}


select
    cast(order_date as date) as order_day,
    count(order_id) as total_orders,
    sum(order_total_amount) as gross_order_value,
    sum(total_paid_amount) as total_revenue_collected,
    round(
        sum(total_paid_amount) / nullif(count(order_id), 0),
        2
    ) as avg_order_value
from {{ ref('silver_orders_enriched') }}
group by cast(order_date as date)
order by order_day desc