-- This test ensures that every order has a positive total price.
-- If any row is returned, the test fails.

select
    order_id,
    total_price
from {{ ref('stg_orders') }}
where total_price< 0