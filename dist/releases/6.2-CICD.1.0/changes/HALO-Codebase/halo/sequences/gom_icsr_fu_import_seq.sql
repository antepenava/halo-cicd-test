-- liquibase formatted sql
-- changeset HALO:1764328916423 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_icsr_fu_import_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_icsr_fu_import_seq.sql:null:a617e2e6d8dd4f12273dec4ec730860333f6c5ba:create

create sequence halo.gom_icsr_fu_import_seq minvalue 1 maxvalue 10000 increment by 1 /* start with n */ nocache noorder cycle nokeep noscale
global;

