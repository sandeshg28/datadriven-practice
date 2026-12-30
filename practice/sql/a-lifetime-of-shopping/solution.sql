select username,
  min(transaction_date) as first_purchase,
  max(transaction_date) as latest_purchase,
  sum(total_amount) as lifetime_spend
from users u
join transactions t
on u.user_id=t.user_id
group by username
order by username
