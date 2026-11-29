SELECT ROUND(LOG(10, 2), 5)        AS log10_2,
       ROUND(126 * LOG(10, 2), 5)  AS decimal_digits,
       CEIL(126 * LOG(10, 2))      AS number_precision
  FROM DUAL;
