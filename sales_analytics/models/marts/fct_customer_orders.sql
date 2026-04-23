with orders as (
    select * from {{ ref('stg_orders') }}
),

customers as (
    select * from {{ ref('stg_customers') }}
),

items as (
    select 
        order_id, 
        sum(total_item_price) as order_total_amount,
        count(*) as item_count
    from {{ ref('stg_lineitems') }}
    group by 1
)

select
    o.order_id,
    o.order_date,
    c.customer_id,
    c.customer_name,
    i.order_total_amount,
    i.item_count
from orders o
join customers c on o.customer_id = c.customer_id
join items i on o.order_id = i.order_id