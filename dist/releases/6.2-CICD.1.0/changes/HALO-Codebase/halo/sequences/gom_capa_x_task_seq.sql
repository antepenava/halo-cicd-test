-- liquibase formatted sql
-- changeset HALO:1764328913390 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_capa_x_task_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_capa_x_task_seq.sql:null:2c6b6b49fd3f402f4aca5c74e2411c986af208a2:create

create sequence halo.gom_capa_x_task_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

