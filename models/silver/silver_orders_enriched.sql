{# Business statement:
"Show one row per order with its total amount paid, how many payment transactions it had,
and a simple payment_status label (Paid, Partially Paid, or Unpaid)."
#}

with payments_summary as (
    select
        order_id,
        sum(payment_amount) as total_paid_amount,
        count(*) as payment_count,
        max(payment_method) as payment_method
    from {{ ref('bronze_payments') }}
    group by order_id
)

select
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_date,
    o.order_total_amount,
    coalesce(p.total_paid_amount, 0) as total_paid_amount,
    coalesce(p.payment_count, 0) as payment_count,
    p.payment_method,
    case
        when coalesce(p.total_paid_amount, 0) >= o.order_total_amount then 'Paid'
        when coalesce(p.total_paid_amount, 0) > 0 then 'Partially Paid'
        else 'Unpaid'
    end as payment_status
from {{ ref('bronze_orders') }} o
left join payments_summary p
    on o.order_id = p.order_id


