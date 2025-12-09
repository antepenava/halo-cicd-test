-- liquibase formatted sql
-- changeset HALO:1764328919875 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_wf_task_instance_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_wf_task_instance_seq.sql:null:525016a4bc4b404d47d88f90358df32d1cb5d790:create

create sequence halo.gom_wf_task_instance_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

