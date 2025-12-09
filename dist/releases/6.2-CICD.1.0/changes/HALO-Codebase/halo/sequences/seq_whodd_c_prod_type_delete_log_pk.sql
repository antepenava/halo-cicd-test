-- liquibase formatted sql
-- changeset HALO:1764328955567 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_prod_type_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_prod_type_delete_log_pk.sql:null:632cee1565394fd64b14f9f8777363f400fe5a75:create

create sequence halo.seq_whodd_c_prod_type_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

