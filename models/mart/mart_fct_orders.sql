with
    order_metrics as (
        select
            order_id as order_items,
            count(*) as total_order_items,
            sum(quantity) as total_qty,
            sum(quantity * unit_price) as total_revenue,
            rank() over (order by total_revenue desc) as revenue_rnk,
            avg(unit_price) as avg_unit_price
        from {{ ref("stg_order_items") }}
        group by order_id
    )

select *
from order_metrics
where revenue_rnk <= 15
