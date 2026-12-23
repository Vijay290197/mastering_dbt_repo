select
    cast(id as number) as product_id,
    trim(name) as product_name,
    initcap(trim(category)) as category,
    cast(price as number(12, 2)) as list_price
from {{ source("bronze_raw_source", "raw_products") }}
