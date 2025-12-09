-- liquibase formatted sql
-- changeset HALO:1764328923855 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_custom_reports_worksheet_pivot_sort_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_custom_reports_worksheet_pivot_sort_pk.sql:null:3a06315e8f5404222383301f8d4a9bb736e5b061:create

create sequence halo.seq_gom_custom_reports_worksheet_pivot_sort_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

