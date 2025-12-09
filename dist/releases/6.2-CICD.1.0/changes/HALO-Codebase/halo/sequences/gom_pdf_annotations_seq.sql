-- liquibase formatted sql
-- changeset HALO:1764328917436 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_pdf_annotations_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_pdf_annotations_seq.sql:null:e1cb87d0ff821b143680ff7a2d3bacaa90045a29:create

create sequence halo.gom_pdf_annotations_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

