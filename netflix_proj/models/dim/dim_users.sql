with ratings as
(
    select DISTINCT user_id from {{ ref('src_ratings')}}
),
tags as 
(
    select DISTINCT user_id from {{ ref('src_ratings')}}
)
select DISTINCT user_id  
from 
(
    select * from ratings
    UNION
    select * from tags
)