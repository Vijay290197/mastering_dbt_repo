select 1 -- 
where (select count(distinct order_id) from {{ ref('stg_order_items') }})
   <> (select count(distinct order_id) from {{ source('raw_src', 'order_items') }})

-- select 1 where <condition> is the shortest way to say "return a row only when the condition is true. 
-- Counts match (1000 = 1000) -> where condition is false. 
-- Counts differ (2014 vs 1000)	-> where condition is true.