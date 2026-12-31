select server_name,log_level,response_time_ms,
  case when log_level in ("CRITICAL","ERROR") then "urgent" else "routine" end as triage
from server_logs
where response_time_ms is not null
