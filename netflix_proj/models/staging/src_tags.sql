with raw_tags AS(
    select * from raw.raw_tags
)
select 
    userId as user_id,
    movieId as movie_id,
    tag,
    to_timestamp(timestamp) as tag_timestamp
from raw_tags