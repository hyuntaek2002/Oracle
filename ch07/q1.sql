COLUMN empnames FORMAT A100

SELECT department_id,
       LISTAGG(emp_name, ',') WITHIN GROUP (ORDER BY emp_name) AS empnames
  FROM employees
 WHERE department_id IS NOT NULL
 GROUP BY department_id
 ORDER BY department_id;

SELECT department_id,
       SUBSTR(SYS_CONNECT_BY_PATH(emp_name, ','), 2) AS empnames
  FROM ( SELECT department_id,
                emp_name,
                ROW_NUMBER() OVER (PARTITION BY department_id ORDER BY emp_name) AS rn,
                COUNT(*) OVER (PARTITION BY department_id) AS cnt
           FROM employees
          WHERE department_id IS NOT NULL
       )
 WHERE rn = cnt
 START WITH rn = 1
CONNECT BY PRIOR rn = rn - 1
       AND PRIOR department_id = department_id
 ORDER BY department_id;
