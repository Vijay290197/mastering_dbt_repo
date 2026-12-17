SELECT
ID as order_item_id,
order_id, -- not "id as order_id"
product_id,
quantity,
unit_price,
quantity * unit_price as line_total
FROM {{ source('raw_src', 'order_items') }}
-- ORDER BY ID DESC

-- SELECT * FROM {{ ref('stg_customers') }} - ISSUE - Cyclic Reference