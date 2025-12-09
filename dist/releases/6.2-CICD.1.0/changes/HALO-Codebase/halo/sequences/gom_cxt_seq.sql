-- liquibase formatted sql
-- changeset HALO:1764328913652 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_cxt_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_cxt_seq.sql:null:c0c61ca54a38704f82cfa20d8e81c83c2b7190a7:create

create sequence halo.gom_cxt_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

