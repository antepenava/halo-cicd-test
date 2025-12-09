-- liquibase formatted sql
-- changeset HALO:1764328918954 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_temp_lob_storage_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_temp_lob_storage_seq.sql:null:03ba15f7f9174a59fea1313898a119f7ebaab9b6:create

create sequence halo.gom_temp_lob_storage_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

