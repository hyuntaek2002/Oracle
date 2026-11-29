SELECT cust_id,
       cust_year_of_birth,
       TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth AS age,
       CASE WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 20 THEN '10대 이하'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth BETWEEN 20 AND 29 THEN '20대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth BETWEEN 30 AND 39 THEN '30대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth BETWEEN 40 AND 49 THEN '40대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth BETWEEN 50 AND 59 THEN '50대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth BETWEEN 60 AND 69 THEN '60대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth BETWEEN 70 AND 79 THEN '70대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth BETWEEN 80 AND 89 THEN '80대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth BETWEEN 90 AND 99 THEN '90대'
            ELSE '100세 이상'
       END AS generation
  FROM customers
 ORDER BY cust_id;
