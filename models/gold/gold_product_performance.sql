{#Business statement:
"Merchandising wants to know which products and categories are driving the most sales—showing
total units sold, total revenue generated, how many distinct orders included the product,
and the average selling price compared to the catalog list price."
#}

select
    product_id,
    product_name,
    category,
    count(distinct order_id) as total_orders,
    sum(quantity) as total_units_sold,
    sum(line_total) as total_revenue,
    round(avg(unit_price), 2) as avg_selling_price,
    max(list_price) as catalog_list_price,
    round(avg(unit_price) - max(list_price), 2) as avg_price_diff
from {{ ref('silver_order_items_enriched') }}
group by product_id, product_name, category
order by total_revenue desc