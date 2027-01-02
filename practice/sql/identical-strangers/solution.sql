select call_id,rtrim(endpoint) as endpoint,method,status,latency,
  user_id,call_time,err_msg
from api_calls
