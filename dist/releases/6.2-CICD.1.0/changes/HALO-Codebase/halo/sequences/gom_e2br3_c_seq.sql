-- liquibase formatted sql
-- changeset HALO:1764328914692 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2br3_c_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2br3_c_seq.sql:null:5517950f2cd9a4c2345489e6c9cec1bc108bf356:create

create sequence halo.gom_e2br3_c_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

