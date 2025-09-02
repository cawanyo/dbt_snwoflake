WITH raw_genome_tags AS (
    SELECT * FROM MOVIELENS.RAW.RAW_GENOME_TAGS
)

SELECT 
    tagId AS tag_id,
    tags
FROM raw_genome_tags