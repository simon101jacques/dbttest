with experiments as (
   select city_name, count (*) as count
from {{ ref('stg_pelmorex_weather__POINT_CLIMATOLOGY_DAY') }}
group by 1 
)

select * from experiments