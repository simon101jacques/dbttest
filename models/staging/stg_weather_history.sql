with source as (
    select * from {{ source('pelmorex_weather', 'POINT_HISTORY_DAY') }}
)

select
DATE_VALID_STD as datefield,
CITY_NAME as city_name,
COUNTRY_CODE as country_code,
MIN_TEMPERATURE_AIR_2M_F as temp_min,
MAX_TEMPERATURE_AIR_2M_F as temp_max,
from source
limit 10

/*select
DATE_VALID_STD as date,
CITY_NAME as city_name,
COUNTRY_CODE as country_code,
MIN_TEMPERATURE_AIR_2M_F as temp_min,
MAX_TEMPERATURE_AIR_2M_F as temp_max,
from source
limit 10*/
