-- liquibase formatted sql
-- changeset HALO:1764328918002 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_psmf_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_psmf_seq.sql:null:54c0bd3bdf1868e7a951112ce656e7b8c69a471f:create

create sequence halo.gom_psmf_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

