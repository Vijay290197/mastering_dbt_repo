{{
    config(
        materialized='view'
    )
}}

SELECT * FROM DBT_DB_ANALYTICS.RAW_DB_SCHEMA.RAW_ORDER_ITEMS