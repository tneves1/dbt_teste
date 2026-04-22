{{ config(materialized='table') }}

WITH pedidos AS (
    SELECT 
        order_id,
        user_id,
        status,
        created_at
    FROM `bigquery-public-data.thelook_ecommerce.orders`
    WHERE status = 'Complete'
)

SELECT * FROM pedidos