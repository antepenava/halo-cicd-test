-- liquibase formatted sql
-- changeset HALO:1764328923785 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_custom_reports_worksheet_pivot_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_custom_reports_worksheet_pivot_pk.sql:null:f59fa1aa7c465b782d4b8a8ad8c03cca1692b397:create

create sequence halo.seq_gom_custom_reports_worksheet_pivot_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

