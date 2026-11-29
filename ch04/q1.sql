COLUMN phone_number FORMAT A20
COLUMN new_phone_number FORMAT A20

SELECT employee_id,
       phone_number,
       '(02)' || SUBSTR(phone_number, 5) AS new_phone_number
  FROM employees
 ORDER BY employee_id;
