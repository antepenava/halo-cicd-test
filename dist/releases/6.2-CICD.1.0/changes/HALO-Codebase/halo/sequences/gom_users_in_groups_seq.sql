-- liquibase formatted sql
-- changeset HALO:1764328919633 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_users_in_groups_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_users_in_groups_seq.sql:null:5bede6661078b80b61ead11d44f227cd1300deb1:create

create sequence halo.gom_users_in_groups_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

