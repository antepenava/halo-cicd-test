-- liquibase formatted sql
-- changeset HALO:1764328916886 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_master_keywords_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_master_keywords_seq.sql:null:af2360381779fe94da914a2a4df303d7562d97d0:create

create sequence halo.gom_master_keywords_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

