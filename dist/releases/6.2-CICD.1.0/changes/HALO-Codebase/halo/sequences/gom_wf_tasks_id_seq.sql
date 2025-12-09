-- liquibase formatted sql
-- changeset HALO:1764328920008 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_wf_tasks_id_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_wf_tasks_id_seq.sql:null:e75687bfbd5d1b4f101a8b719ce90f02af6d7a1b:create

create sequence halo.gom_wf_tasks_id_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

