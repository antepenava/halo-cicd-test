-- liquibase formatted sql
-- changeset HALO:1764328930862 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_temp_audit_pk.sql:null:55a4ca9151f49a106e6bedffc2a37e0042d2abf8:create

create sequence halo.seq_gom_process_master_temp_audit_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

