select svc_name,
  round(100.0*sum(case when lower(severity) in('critical','high') then 1 end)
    /count(*),1) as urgent_pct
from alert_events
group by svc_name
having sum(case when lower(severity)='critical' then 1 else 0 end)>
0.80*sum(case when lower(severity) in ('crtical','high') then 1 else 0 end)
order by urgent_pct desc
