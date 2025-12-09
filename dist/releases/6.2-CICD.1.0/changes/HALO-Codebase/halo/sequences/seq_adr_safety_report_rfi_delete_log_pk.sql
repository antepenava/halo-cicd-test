-- liquibase formatted sql
-- changeset HALO:1764328921371 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_adr_safety_report_rfi_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_adr_safety_report_rfi_delete_log_pk.sql:null:fc304c7a10747bb55e57464a5bb654278fd6074c:create

create sequence halo.seq_adr_safety_report_rfi_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

