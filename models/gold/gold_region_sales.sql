{#Business statement: "Regional managers want to see how each region is performing—how many total customers live there,
how many actually placed orders, their total collected revenue,
and the average revenue per customer."
#}

select
    region,
    customer_segment,
    count(customer_id) as total_customers,
    count_if(total_orders > 0) as active_customers,
    sum(total_orders) as total_orders,
    sum(total_paid_amount) as total_revenue,
    round(
        sum(total_paid_amount) / nullif(count(customer_id), 0),
        2
    ) as avg_revenue_per_customer
from {{ ref('silver_customer') }}
group by region, customer_segment
order by total_revenue desc