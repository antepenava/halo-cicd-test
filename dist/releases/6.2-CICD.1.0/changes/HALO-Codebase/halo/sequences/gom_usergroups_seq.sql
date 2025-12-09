-- liquibase formatted sql
-- changeset HALO:1764328919575 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_usergroups_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_usergroups_seq.sql:null:36e73012b8e0496ddaa892a4946691836f3f71b0:create

create sequence halo.gom_usergroups_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

