-- liquibase formatted sql
-- changeset HALO:1764328933091 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_wf_task_notifications_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_wf_task_notifications_delete_log_pk.sql:null:80f618ca691167891bd16a3d43bf22951a4419d8:create

create sequence halo.seq_gom_wf_task_notifications_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

