COLUMN emp_name FORMAT A20

select a.employee_id, a.emp_name, b.job_id, b.department_id
  from employees a,
       job_history b
 where a.employee_id = b.employee_id(+)
   and b.department_id(+) IN (80)
   and a.employee_id IN (100, 101, 176)
 order by a.employee_id, b.job_id;

select a.employee_id, a.emp_name, b.job_id, b.department_id
  from employees a,
       job_history b
 where a.employee_id = b.employee_id(+)
   and b.department_id(+) = 80
   and a.employee_id IN (100, 101, 176)
 order by a.employee_id, b.job_id;
