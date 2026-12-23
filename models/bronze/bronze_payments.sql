select
    cast(id as number) as payment_id,
    cast(order_id as number) as order_id,
    cast(amount as number(12,2)) as payment_amount,
    initcap(trim(payment_method)) as payment_method,
    cast(payment_date as timestamp_ntz) as payment_date
from {{ source('bronze_raw_source', 'raw_payments') }}