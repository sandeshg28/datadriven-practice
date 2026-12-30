select log_id,lower(env_name) as env_name
from deploy_logs
where status regexp "(?i)failed"
