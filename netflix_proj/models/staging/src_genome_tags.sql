with raw_genome_tags AS(
    select * from raw.raw_genome_tags
)
select 
    tagId as tag_id,
    tag
from raw_genome_tags