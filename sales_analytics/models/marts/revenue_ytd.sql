with monthly_revenue as (
    select
        date_trunc('month', order_date) as revenue_month,
        -- Extract the year so we can partition our running total
        date_trunc('year', order_date) as revenue_year,
        sum(total_price) as gross_revenue
    from {{ ref('stg_orders') }}
    group by 1, 2
),

calculations as (
    select
        revenue_month,
        revenue_year,
        gross_revenue,
        -- 1. Previous Month Revenue (Look back 1 row)
        lag(gross_revenue) over (order by revenue_month) as previous_month_revenue,
        
        -- 2. Running Total / YTD Revenue
        -- We partition by year so it resets every January
        sum(gross_revenue) over (
            partition by revenue_year 
            order by revenue_month 
            rows between unbounded preceding and current row
        ) as ytd_revenue
    from monthly_revenue
)

select
    revenue_month,
    gross_revenue,
    previous_month_revenue,
    -- Calculate MoM Growth
    round(
        (gross_revenue - previous_month_revenue) / nullif(previous_month_revenue, 0) * 100, 
        2
    ) as mom_growth_percentage,
    ytd_revenue
from calculations
order by revenue_month desc