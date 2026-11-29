CREATE TABLE ORDERS (
    ORDER_ID      NUMBER(12,0),
    ORDER_DATE    DATE,
    ORDER_MODE    VARCHAR2(8 BYTE),
    CUSTOMER_ID   NUMBER(6,0),
    ORDER_STATUS  NUMBER(2,0),
    ORDER_TOTAL   NUMBER(8,2) DEFAULT 0,
    SALES_REP_ID  NUMBER(6,0),
    PROMOTION_ID  NUMBER(6,0),
    CONSTRAINT PK_ORDER PRIMARY KEY (ORDER_ID),
    CONSTRAINT CK_ORDER_MODE CHECK (ORDER_MODE IN ('direct', 'online'))
);

DESC ORDERS;

COLUMN constraint_name FORMAT A20
COLUMN search_condition_vc FORMAT A40
COLUMN column_name FORMAT A20
COLUMN data_default FORMAT A15

SELECT constraint_name, constraint_type, search_condition_vc
  FROM user_constraints
 WHERE table_name = 'ORDERS';

SELECT column_name, data_default
  FROM user_tab_columns
 WHERE table_name = 'ORDERS'
   AND data_default IS NOT NULL;
