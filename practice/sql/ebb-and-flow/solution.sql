with cte as(
  select date_format(transaction_date,"%Y-%m") as month,
  sum(total_amount) as revenue
  from transactions 
  group by date_format(transaction_date,"%Y-%m")
),
cte2 as(
  select month,revenue,
    lag(revenue) over(order by month) as lg
  from cte
)
select month,revenue,round((-lg+revenue)/lg*100,2) as pct_change from cte2
