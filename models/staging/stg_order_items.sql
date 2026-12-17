SELECT
ID as order_id,
order_id as order_items_id,
product_id,
quantity,
unit_price,
quantity * unit_price as price
FROM {{ source('raw_src', 'order_items') }}
-- ORDER BY ID DESC

-- SELECT * FROM {{ ref('stg_customers') }} - ISSUE - Cyclic Reference