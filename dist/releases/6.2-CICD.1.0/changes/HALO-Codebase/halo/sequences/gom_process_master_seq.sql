-- liquibase formatted sql
-- changeset HALO:1764328917698 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_process_master_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_process_master_seq.sql:null:6182ecc055f023cd6b16e57853c8b559846b913b:create

create sequence halo.gom_process_master_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

