-- liquibase formatted sql
-- changeset HALO:1764328914038 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_document_folders_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_document_folders_seq.sql:null:40818dc391bd068e071f1c07bfaa560b4f8e049f:create

create sequence halo.gom_document_folders_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

