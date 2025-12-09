-- liquibase formatted sql
-- changeset HALO:1764328916367 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_halo_entities_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_halo_entities_seq.sql:null:45d8218dc70cdfa8c526c75190290bbc2c17aea4:create

create sequence halo.gom_halo_entities_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

