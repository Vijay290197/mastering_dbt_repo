SELECT
ID as customer_id,
name as customer_name,
lower(email) as email,
region,
created_at,
updated_at,
DATEDIFF('month', created_at, updated_at) as months_update
FROM {{ source('raw_src', 'customers') }}