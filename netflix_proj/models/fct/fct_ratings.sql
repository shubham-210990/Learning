{{
    config(
        materialized ='incremental',
        on_schema_changes= 'fail'
    )
}}

with src_ratings as(
    select * from {{ ref('src_ratings')}}
)

select 
    user_id,
    movie_id,
    rating,
    rating_timestamp
from src_ratings
where rating is NOT NULL

{% if is_incremental() %}
    AND rating_timestamp > (select MAX(rating_timestamp) FROM {{ this }})
{% endif %}