with src_movies as 
(
    select * from {{ ref('src_movies')}} 
)
select
    movie_id,
    UPPER(TRIM(title)) as movie_title,
    string_to_array(genres,'|')  as genres_array
from src_movies