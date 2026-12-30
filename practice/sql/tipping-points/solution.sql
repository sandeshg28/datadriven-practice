with cte as(
  select svc_name,checked,status,lag(status) over(partition by svc_name order by checked) as lg
  from svc_health
  order by checked
)
select svc_name,checked,lower(lg) as previous_status,
  lower(status) as current_status from cte
where previous_status!=current_status
and previous_status is not null
order by svc_name
