-- liquibase formatted sql
-- changeset HALO:1764328919803 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_wf_task_actions_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_wf_task_actions_seq.sql:null:82006d395b940a14434cb6609511470686d8a416:create

create sequence halo.gom_wf_task_actions_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

