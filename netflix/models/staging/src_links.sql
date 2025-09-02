WITH raw_links AS (
    SELECT * FROM MOVIELENS.RAW.RAW_LINKS
)

SELECT 
    movieId AS movie_id,
    IMDBID AS imdb_id,
    TMDBID AS tmdb_id
FROM raw_links