-- tests/assert_forecast_has_recent_data.sql

with dates as (
    -- Generate a list of the last 7 days
    select 
        dateadd(day, -seq4(), current_date()) as expected_date
    from table(generator(rowcount => 7))
),

forecast_counts as (
    -- Count how many rows exist per day in your staging model
    select 
        date_valid_std,
        count(*) as row_count
    from {{ ref('stg_pelmorex_weather__POINT_FORECAST_DAY') }}
    where date_valid_std >= dateadd(day, -7, current_date())
    group by 1
)

select 
    d.expected_date
from dates d
left join forecast_counts f on d.expected_date = f.date_valid_std
-- If the row_count is null or 0, it means a day is missing!
where f.row_count is null or f.row_count = 0