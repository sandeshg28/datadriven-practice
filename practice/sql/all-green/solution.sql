select 
  repo_name,
  sum(case when status="success" then 1 end) as success_count
from ci_builds
group by repo_name
order by success_count desc,repo_name
