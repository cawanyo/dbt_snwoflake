WITH raw_ratings AS (
    SELECT * FROM MOVIELENS.RAW.RAW_RATINGS
)

SELECT 
    userId AS user_id,
    movieId AS movie_id,
    ratings,
    timestamp as rating_timestamp
FROM raw_ratings