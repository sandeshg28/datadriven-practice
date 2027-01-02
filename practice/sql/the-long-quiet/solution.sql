with cte as(
  select event_type,user_id,event_timestamp,
    lag(event_timestamp) over(partition by event_type order by event_timestamp) as lg
  from event_data
  where user_id is not null
)
select event_type,sum(timestampdiff(second,lg,event_timestamp)/3600.0) as total_hours
from cte 
where lg is not null and timestampdiff(second,lg,event_timestamp)/3600.0>720
group by event_type
