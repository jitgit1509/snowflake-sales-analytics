with monthly_revenue as (
    -- Aggregate revenue by month
    select
        date_trunc('month', order_date) as revenue_month,
        sum(total_price) as gross_revenue
    from {{ ref('stg_orders') }}
    group by 1
),

previous_month_calc as (
    -- Use LAG to get the revenue from the row before (previous month)
    select
        revenue_month,
        gross_revenue,
        lag(gross_revenue) over (order by revenue_month) as previous_month_revenue
    from monthly_revenue
)

select
    revenue_month,
    gross_revenue,
    previous_month_revenue,
    -- Calculate percentage growth
    round(
        (gross_revenue - previous_month_revenue) / nullif(previous_month_revenue, 0) * 100, 
        2
    ) as mom_growth_percentage
from previous_month_calc
order by revenue_month desc