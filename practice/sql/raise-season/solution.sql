with ranked as (
  select
    *,
    ROW_NUMBER() over (partition by department order by salary desc) as rn
  from employees
)
select
  employee_id,
  emp_name,
  department,
  salary
from ranked
where rn <= 10
order by department, salary desc;
