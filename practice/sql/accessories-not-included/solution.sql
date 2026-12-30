select user_id
from search_queries
where search_term regexp "desk|monitor|cable|mouse" 
and search_term not regexp "mat|arm|management" 
group by user_id
