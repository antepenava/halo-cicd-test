-- liquibase formatted sql
-- changeset HALO:1764328933147 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_wf_tasks_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_wf_tasks_delete_log_pk.sql:null:22d921f0d958329819b8e3344386fc5772657b1b:create

create sequence halo.seq_gom_wf_tasks_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

