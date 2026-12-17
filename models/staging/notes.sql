{#

1. dbt build --select mdl_customers mdl_order_items
2. materialized='table', transient = false -- This will create Permanent Table
3. materialized='table', secure = true -- Creats SECURE VIEW (i.e., DDL command not visbible)
4. -- SELECT * FROM {{ ref('mdl_customers') }} - ISSUE - Cyclic Reference



#}