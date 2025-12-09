-- liquibase formatted sql
-- changeset HALO:1764328933046 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_wf_task_actions_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_wf_task_actions_delete_log_pk.sql:null:0c2d24719dea6fe651073367ef6ab437847729b4:create

create sequence halo.seq_gom_wf_task_actions_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

