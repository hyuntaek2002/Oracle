SELECT cust_id,
       cust_year_of_birth,
       TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth AS age,
       DECODE(TRUNC((TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth) / 10),
              3, '30대',
              4, '40대',
              5, '50대',
              '기타') AS generation
  FROM customers
 ORDER BY cust_id;
