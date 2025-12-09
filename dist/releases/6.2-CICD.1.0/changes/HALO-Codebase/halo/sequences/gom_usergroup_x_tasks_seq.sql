-- liquibase formatted sql
-- changeset HALO:1764328919520 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_usergroup_x_tasks_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_usergroup_x_tasks_seq.sql:null:77e75f26c5608b95cb0e16035ea2e9bd21691637:create

create sequence halo.gom_usergroup_x_tasks_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

