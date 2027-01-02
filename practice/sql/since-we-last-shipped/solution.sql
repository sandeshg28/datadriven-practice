with cte as(
  select svc_name,deploy_at,
    lag(deploy_at) over(partition by svc_name order by deploy_at) as lg
  from deploy_logs
order by svc_name
)
select svc_name,avg(timestampdiff(second,lg,deploy_at)/86400.0) as avg_gap_days
from cte 
group by svc_name
