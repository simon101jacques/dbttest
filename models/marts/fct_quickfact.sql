with 

forecast as (
    select
        city_name,
        date_trunc('day', date_valid_std) as weather_month,
        avg(__avg_wind_speed_10m_mph) as fc_avg_forecasted_wind
    from {{ ref('stg_pelmorex_weather__POINT_FORECAST_DAY') }}
    where date_trunc('month', date_valid_std) IN ('2026-04-01', '2026-03-01')
    group by 1, 2
),

history as (
    select
        city_name,
        date_trunc('day', date_valid_std) as weather_month,
        avg(__avg_wind_speed_10m_mph) as h_avg_actual_wind_speed_mph
    from {{ ref('stg_pelmorex_weather__POINT_HISTORY_DAY') }}
    where date_trunc('month', date_valid_std) IN ('2026-04-01', '2026-03-01')
    group by 1, 2
),

joined as (
    select
        h.city_name,
        h.weather_month,
        h.h_avg_actual_wind_speed_mph,
        f.fc_avg_forecasted_wind
    from history h
    left join forecast f 
        on h.city_name = f.city_name 
        and h.weather_month = f.weather_month
order by 1,2        
)

select * from joined