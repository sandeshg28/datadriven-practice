with cte as(
  select task_name,logical_date,run_state,
    lag(logical_date) over(partition by task_name order by logical_date) as prev_healthy
  from pipeline_runs
  where run_state in ("success","skipped")
)
select task_name,logical_date from cte where
 prev_healthy is not null
and logical_date-prev_healthy>1
