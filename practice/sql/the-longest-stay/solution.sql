select u.user_id,username,count(distinct session_id) as session_count,
  max(session_duration_sec) as longest_session_sec   
from users u
left join user_sessions us
on u.user_id=us.user_id
group by us.user_id,username
order by username
