select
    region,
    count(*) as customer_count,
    min(created_at) as first_signup,
    max(updated_at) as last_updated
from {{ ref("stg_customers") }}
group by 1
order by 2 desc
