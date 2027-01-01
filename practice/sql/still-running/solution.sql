with cte as(
  select job_name,
    1.0*sum(case when status='running' and ended>started then timestampdiff(minute,started,ended) else 0 end)/60 as running_hours
    from batch_jobs
    group by job_name
)
select job_name,round(running_hours,2)
from cte
