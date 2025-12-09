-- liquibase formatted sql
-- changeset HALO:1764328956151 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_substance_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_substance_delete_log_pk.sql:null:28c8c723d1c4381c18d25b52cc7a8f9edf86b927:create

create sequence halo.seq_whodd_c_substance_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

