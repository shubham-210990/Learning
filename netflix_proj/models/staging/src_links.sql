with raw_links AS(
    select * from raw.raw_links
)
select 
    movieId as movie_id,
    imdbId as imdb_id,
    tmdbId as tmdb_id
from raw_links