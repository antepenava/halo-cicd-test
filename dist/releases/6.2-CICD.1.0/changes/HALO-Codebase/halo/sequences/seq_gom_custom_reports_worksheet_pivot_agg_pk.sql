-- liquibase formatted sql
-- changeset HALO:1764328923724 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_custom_reports_worksheet_pivot_agg_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_custom_reports_worksheet_pivot_agg_pk.sql:null:b83d03851f3acb4fa0509e337fba1b39e3231934:create

create sequence halo.seq_gom_custom_reports_worksheet_pivot_agg_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

