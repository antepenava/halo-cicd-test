-- liquibase formatted sql
-- changeset HALO:1764328930034 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_orgentities_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_orgentities_delete_log_pk.sql:null:c26033fca29e0ef8b0a8e4df4aad9aa39b51aedb:create

create sequence halo.seq_gom_orgentities_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

