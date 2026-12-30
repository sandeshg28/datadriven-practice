with art as(
  select content_id,title,publish_date
  from content_items
  where content_type="article"
),
pod as(
  select content_id,title,publish_date
  from content_items
  where content_type="podcast"
)
select
   a.content_id as article_id,
   a.title as article_id,
   p.content_id as podcast_id,
   p.title as podcast_title
from art a full outer join pod p on
a.publish_date=p.publish_date
