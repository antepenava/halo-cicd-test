-- liquibase formatted sql
-- changeset HALO:1764328934916 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mart_import_fail.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mart_import_fail.sql:null:3a46b7fe5b4b11a0fcadaaac336bbca417fcd847:create

create sequence halo.seq_mart_import_fail minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

