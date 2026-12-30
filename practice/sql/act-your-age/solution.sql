select age_bucket,sum(revenue) as total_revenue
from users u join ad_impressions ad on u.user_id=ad.user_id
group by age_bucket
having age_bucket is not null
order by total_revenue desc
