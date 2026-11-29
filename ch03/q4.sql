SELECT employee_id, salary
  FROM employees
 WHERE salary BETWEEN 2000 AND 2500
 ORDER BY employee_id;

SELECT employee_id, salary
  FROM employees
 WHERE salary >= 2000
   AND salary <= 2500
 ORDER BY employee_id;
