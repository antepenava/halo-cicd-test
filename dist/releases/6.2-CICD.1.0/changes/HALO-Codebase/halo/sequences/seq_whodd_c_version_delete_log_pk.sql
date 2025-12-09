-- liquibase formatted sql
-- changeset HALO:1764328957194 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_version_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_version_delete_log_pk.sql:null:8af2a4eeaa0fdcaa74cd7ac8d805997d5941653b:create

create sequence halo.seq_whodd_c_version_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

