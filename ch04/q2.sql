COLUMN 사원명 FORMAT A25

SELECT employee_id AS 사원번호,
       emp_name AS 사원명,
       TO_CHAR(hire_date, 'YYYY-MM-DD') AS 입사일자,
       TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date) / 12) AS 근속년수
  FROM employees
 WHERE TRUNC(MONTHS_BETWEEN(SYSDATE, hire_date) / 12) >= 10
 ORDER BY 근속년수 DESC, hire_date;
