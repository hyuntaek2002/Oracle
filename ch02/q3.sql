CREATE TABLE PROMOTIONS (
    PROMO_ID    NUMBER(6,0),
    PROMO_NAME  VARCHAR2(20),
    CONSTRAINT PK_PROMOTIONS PRIMARY KEY (PROMO_ID)
);

DESC PROMOTIONS;

COLUMN constraint_name FORMAT A20
COLUMN column_name FORMAT A20

SELECT constraint_name, column_name, position
  FROM user_cons_columns
 WHERE table_name = 'PROMOTIONS';
