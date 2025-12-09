-- liquibase formatted sql
-- changeset HALO:1764328921250 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_adr_safety_report_field_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_adr_safety_report_field_delete_log_pk.sql:null:ec9d981c62c314b6e63c1d0fe9557bee50c9e80c:create

create sequence halo.seq_adr_safety_report_field_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

