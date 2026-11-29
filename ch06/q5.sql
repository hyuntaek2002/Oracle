COLUMN department_name FORMAT A20

SELECT a.department_id, a.department_name
  FROM departments a
 WHERE EXISTS ( SELECT 1
                  FROM job_history b
                 WHERE a.department_id = b.department_id )
 ORDER BY a.department_id;

SELECT a.department_id, a.department_name
  FROM departments a
 WHERE a.department_id IN ( SELECT b.department_id
                              FROM job_history b )
 ORDER BY a.department_id;
