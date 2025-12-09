-- liquibase formatted sql
-- changeset HALO:1764328923917 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_custom_reports_worksheet_rpts_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_custom_reports_worksheet_rpts_pk.sql:null:a66e635387b122677816f0e1870c8e772f879b81:create

create sequence halo.seq_gom_custom_reports_worksheet_rpts_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

