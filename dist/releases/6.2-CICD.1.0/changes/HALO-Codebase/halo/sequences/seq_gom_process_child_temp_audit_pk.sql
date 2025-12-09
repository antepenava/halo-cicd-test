-- liquibase formatted sql
-- changeset HALO:1764328930550 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_child_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_child_temp_audit_pk.sql:null:4beac89fa722ed9c4376ee9d4c400e0fdea3bb4d:create

create sequence halo.seq_gom_process_child_temp_audit_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

