-- with cte as(
--   select job_date,
--     job_name,
--     rows_done,
--     dense_rank() over(partition by job_date order by rows_done desc) as drnk
--   from batch_jobs
-- )
-- select date(started) as job_date,job_name,max(rows_done) from batch_jobs
-- where ended is not null and status="completed" 
-- and timestampdiff(day,started,ended)<=1
-- group by job_date
-- order by job_date
select date(started) as job_date,job_name,max(rows_done) as rows_done
from batch_jobs
where rows_done is not null
group by job_date
order by job_date
