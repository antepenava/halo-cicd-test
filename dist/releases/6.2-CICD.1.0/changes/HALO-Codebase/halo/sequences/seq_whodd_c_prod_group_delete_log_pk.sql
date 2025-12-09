-- liquibase formatted sql
-- changeset HALO:1764328955368 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_prod_group_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_prod_group_delete_log_pk.sql:null:c099396f41bd073f61f9e332a9bc5bc0ddb0018c:create

create sequence halo.seq_whodd_c_prod_group_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

