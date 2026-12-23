select
    cast(id as number) as order_id,
    cast(customer_id as number) as customer_id,
    upper(trim(status)) as order_status,
    cast(order_date as timestamp_ntz) as order_date,
    -- to_varchar(cast(order_date as date), 'DD/MM/YYYY') as order_date,
    cast(total_amount as number(12,2)) as order_total_amount,
    cast(created_at as timestamp_ntz) as created_at,
    cast(updated_at as timestamp_ntz) as updated_at
 FROM {{ source('bronze_raw_source', 'raw_orders') }}