select
    cast(id as number) as order_item_id,
    cast(order_id as number) as order_id,
    cast(product_id as number) as product_id,
    cast(quantity as number) as quantity,
    cast(unit_price as number(12,2)) as unit_price,
    cast(quantity * unit_price as number(12,2)) as line_total
from {{ source('bronze_raw_source', 'raw_order_items') }}