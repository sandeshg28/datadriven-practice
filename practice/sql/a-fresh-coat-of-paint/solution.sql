select lower(page_url) as "page_url",count(*) as view_count
from page_views
group by lower(page_url)
order by view_count desc
