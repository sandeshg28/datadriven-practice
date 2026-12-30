select count(distinct um.user_id) as active_acounts 
from user_segment_memberships um
join users u
on u.user_id=um.user_id
where valid_to is null and account_status regexp "^active"
