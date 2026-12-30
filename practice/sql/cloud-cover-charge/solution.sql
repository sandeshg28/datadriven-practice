select date_format(bill_date,"%Y-%m") as month,
  sum(case when provider regexp "(?i)aws" then amount else 0 end) as aws_total,
  sum(case when provider regexp "(?i)gcp" then amount else 0 end) as gcp_total,
  sum(case when provider regexp "(?i)azure" then amount else 0 end) as azure_total
from cloud_costs
group by month
order by month
