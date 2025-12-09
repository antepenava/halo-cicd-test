-- liquibase formatted sql
-- changeset HALO:1764328928016 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_icsr_json_import_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_icsr_json_import_log_pk.sql:null:7e0f6e6148165fd838bb29a77d1bd89c9b82c58d:create

create sequence halo.seq_gom_e2br3_icsr_json_import_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

