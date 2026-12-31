with cte as(
  select employee_id,emp_name,department,salary,
    dense_rank() over(order by salary desc) as drnk
  from employees
)
select employee_id,emp_name,department,salary from cte where drnk=2
