-- liquibase formatted sql
-- changeset HALO:1764328917383 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_pdf_annotation_extracts_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_pdf_annotation_extracts_seq.sql:null:abeb74cedec8c1b5c1bee6be47200ae2f19db46c:create

create sequence halo.gom_pdf_annotation_extracts_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

