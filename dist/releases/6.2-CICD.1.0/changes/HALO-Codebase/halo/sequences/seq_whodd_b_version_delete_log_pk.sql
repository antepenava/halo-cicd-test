-- liquibase formatted sql
-- changeset HALO:1764328953007 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_version_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_version_delete_log_pk.sql:null:6ae653fe5412e70198b72758098a0182d55cc933:create

create sequence halo.seq_whodd_b_version_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

