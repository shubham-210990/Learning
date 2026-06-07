{{ config(materialized ='table')}}

with fct_ratings as
(
    select * from {{ ref('fct_ratings')}}
),
seed_dates as
(
    select * from {{ ref('seed_movie_release_date')}}
)

select 
    f.*,
        CASE 
            WHEN s.release_date IS NULL THEN 'unknown'
            ELSE 'known'
        END AS release_info_available    
from fct_ratings f
LEFT JOIN seed_dates s 
ON f.movie_id=s.movie_id