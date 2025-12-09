-- liquibase formatted sql
-- changeset HALO:1764328952624 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_manufacturers_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_manufacturers_delete_log_pk.sql:null:173986d83a38c778602e0a262d339e7956688c07:create

create sequence halo.seq_whodd_b_manufacturers_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

