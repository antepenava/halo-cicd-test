-- liquibase formatted sql
-- changeset HALO:1764328913133 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_blobs_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_blobs_seq.sql:null:d7affa5794725204f646341076f3f4bf71358922:create

create sequence halo.gom_blobs_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

