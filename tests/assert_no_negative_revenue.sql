select
order_id,
line_total
from {{ ref("stg_order_items") }}
where line_total < 0
