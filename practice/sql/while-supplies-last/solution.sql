select category,count(distinct t.product_id) as products_sold,
  sum(total_amount) as total_revenue
from transactions t 
join products p
on t.product_id=p.product_id
where in_stock
group by category
order by total_revenue desc
