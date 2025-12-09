-- liquibase formatted sql
-- changeset HALO:1764328950404 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_sales_mart_dataqueryrun_dec_ll_product_id.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_sales_mart_dataqueryrun_dec_ll_product_id.sql:null:8803177f7e47d9ff399cda945419fec4681a4e8d:create

create sequence halo.seq_sales_mart_dataqueryrun_dec_ll_product_id minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

