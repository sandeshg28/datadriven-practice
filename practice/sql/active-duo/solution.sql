select u.username from users u
join transactions t on t.user_id=u.user_id
join user_sessions us on u.user_id=us.user_id
group by username
order by u.username
