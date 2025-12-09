-- liquibase formatted sql
-- changeset HALO:1764328923659 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_custom_reports_worksheet_group_by_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_custom_reports_worksheet_group_by_pk.sql:null:9229675bd6e48c0705e179f33cd7e28463cb4b92:create

create sequence halo.seq_gom_custom_reports_worksheet_group_by_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

