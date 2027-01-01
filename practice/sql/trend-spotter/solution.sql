select user_id,total_amount,transaction_date,
  lag(total_amount) over(partition by user_id order by transaction_date) as prev_amount
from transactions
order by user_id
