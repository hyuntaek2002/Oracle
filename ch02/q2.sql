CREATE TABLE ORDER_ITEMS (
    ORDER_ID      NUMBER(12,0),
    LINE_ITEM_ID  NUMBER(3,0),
    PRODUCT_ID    NUMBER(3,0),
    UNIT_PRICE    NUMBER(8,2) DEFAULT 0,
    QUANTITY      NUMBER(8,0) DEFAULT 0,
    CONSTRAINT PK_ORDER_ITEMS PRIMARY KEY (ORDER_ID, LINE_ITEM_ID)
);

DESC ORDER_ITEMS;

COLUMN constraint_name FORMAT A20
COLUMN column_name FORMAT A20
COLUMN data_default FORMAT A15

SELECT constraint_name, column_name, position
  FROM user_cons_columns
 WHERE table_name = 'ORDER_ITEMS'
 ORDER BY position;

SELECT column_name, data_default
  FROM user_tab_columns
 WHERE table_name = 'ORDER_ITEMS'
   AND data_default IS NOT NULL;
