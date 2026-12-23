{# Business statement:
"Finance and Operations want a single order-level view that brings together
the order header, its line-item rollup (how many units and total item value were ordered), and
its payment status—plus a clear flag for completed, paid orders and
a reconciliation difference between order_total_amount and items_gross_amount."
#}
with orders as (
    select * from {{ ref('bronze_orders') }}
),

payments as (
    select
        order_id,
        sum(payment_amount) as total_paid_amount,
        count(*) as payment_count,
        max(payment_method) as payment_method,
        max(payment_date) as last_payment_date
    from {{ ref('bronze_payments') }}
    group by order_id
),

item_rollups as (
    select
        order_id,
        sum(quantity) as total_units,
        count(*) as line_item_count,
        sum(line_total) as items_gross_amount
    from {{ ref('silver_order_items_enriched') }}
    group by order_id
)

select
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_date,
    cast(o.order_date as date) as order_date_day,
    o.order_total_amount,
    coalesce(ir.total_units, 0) as total_units,
    coalesce(ir.line_item_count, 0) as line_item_count,
    coalesce(ir.items_gross_amount, 0) as items_gross_amount,
    cast(o.order_total_amount - coalesce(ir.items_gross_amount, 0) as number(12,2)) as order_vs_items_diff,
    coalesce(p.total_paid_amount, 0) as total_paid_amount,
    coalesce(p.payment_count, 0) as payment_count,
    p.payment_method,
    p.last_payment_date,
    (o.order_status = 'COMPLETED' and p.order_id is not null) as is_paid_completed_order,
    o.created_at,
    o.updated_at
from orders o
left join item_rollups ir
    on o.order_id = ir.order_id
left join payments p
    on o.order_id = p.order_id