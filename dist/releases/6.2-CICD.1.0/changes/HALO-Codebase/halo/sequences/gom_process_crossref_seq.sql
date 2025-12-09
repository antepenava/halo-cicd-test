-- liquibase formatted sql
-- changeset HALO:1764328917589 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_process_crossref_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_process_crossref_seq.sql:null:141e5c9cfb3d88de077fabda045212c4d51ab3f3:create

create sequence halo.gom_process_crossref_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

