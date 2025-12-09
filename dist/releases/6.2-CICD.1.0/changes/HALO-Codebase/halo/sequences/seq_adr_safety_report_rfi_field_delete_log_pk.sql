-- liquibase formatted sql
-- changeset HALO:1764328921437 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_adr_safety_report_rfi_field_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_adr_safety_report_rfi_field_delete_log_pk.sql:null:d2cb719dc32bb04f590e3ea711e6629c7c844e39:create

create sequence halo.seq_adr_safety_report_rfi_field_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

