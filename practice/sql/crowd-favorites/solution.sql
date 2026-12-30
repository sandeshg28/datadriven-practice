with cte as(
  select product_name,category,rating,
    dense_rank() over(partition by category order by rating desc) as drnk
  from products
)
select product_name,category,rating from cte where drnk=1
