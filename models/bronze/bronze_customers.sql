select
    cast(id as number) as customer_id,              -- cast - converts a data type
    trim(name) as customer_name,                    -- trim - remove space
    lower(trim(email)) as email,                    -- lower trim - Converts text to lowercase
    initcap(trim(region)) as region,                -- initcap - Capitalizes the first letter of each word
    cast(created_at as timestamp_ntz) as created_at, -- NTZ - No Time Zone
    cast(updated_at as timestamp_ntz) as last_update
from {{ source("bronze_raw_source", "raw_customers") }}

-- to_varchar(cast(order_date as date), 'DD/MM/YYYY') as order_date_dd_mm_yyyy