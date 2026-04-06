-- This model aggregates hourly/point data into a daily fact table
with weather_history as (
    -- NOTICE: We use ref() here, not source()
    select * from {{ ref('stg_weather_history') }}
),

daily_agg as (
    select
        city_name,
        country_code,
        datefield as forecast_date,
        -- Aggregations (The "Fact" part)
        avg(temp_min) as avg_daily_temp,
        max(temp_min) as max_daily_temp,
        min(temp_min) as min_daily_temp
    from weather_history
    group by 1, 2, 3
)

select * from daily_agg