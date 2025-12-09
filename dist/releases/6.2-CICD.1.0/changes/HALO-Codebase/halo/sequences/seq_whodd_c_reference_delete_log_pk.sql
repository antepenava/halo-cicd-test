-- liquibase formatted sql
-- changeset HALO:1764328955763 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_reference_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_reference_delete_log_pk.sql:null:1513687ac068de5ab2ee4ddd1b06e5b3ba1a8c39:create

create sequence halo.seq_whodd_c_reference_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

