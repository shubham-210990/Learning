with raw_ratings AS(
    select * from raw.raw_ratings
)
select 
    userId as user_id,
    movieId as movie_id,
    rating,
    to_timestamp(timestamp) as rating_timestamp
from raw_ratings