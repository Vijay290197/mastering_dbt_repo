{# Business statement:
"Merchandising wants every order line item to show which
product was bought, its category, its catalog list price, and the actual line total.
so we can compare catalog pricing against what was charged."
#}

with
    order_items as (select * from {{ ref("bronze_order_items") }}),
    products as (select * from {{ ref("bronze_products") }})
select
    oi.order_item_id,
    oi.order_id,
    oi.product_id,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    p.list_price,
    oi.line_total
from order_items oi
left join products p on oi.product_id = p.product_id
