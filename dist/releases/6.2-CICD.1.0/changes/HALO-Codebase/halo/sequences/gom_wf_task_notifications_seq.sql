-- liquibase formatted sql
-- changeset HALO:1764328919940 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_wf_task_notifications_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_wf_task_notifications_seq.sql:null:ba246b11bb18ef869ce2a032e0089eb8973a8fb4:create

create sequence halo.gom_wf_task_notifications_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

