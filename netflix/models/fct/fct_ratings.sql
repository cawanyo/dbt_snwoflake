{{
    config(
        materialized='incremental',
        on_schema_change='fail'
    )
}}


WITH src_ratings AS (
    SELECT * FROM {{ ref('src_ratings') }}
)

SELECT 
    user_id,
    movie_id,
    ratings,
    rating_timestamp
FROM src_ratings
WHERE ratings IS NOT NULL
{% if is_incremental() %}
    AND  rating_timestamp > (SELECT MAX(rating_timestamp) FROM {{ this }})
{% endif %}