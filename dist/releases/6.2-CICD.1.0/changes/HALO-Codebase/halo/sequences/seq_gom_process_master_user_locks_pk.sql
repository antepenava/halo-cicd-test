-- liquibase formatted sql
-- changeset HALO:1764328930923 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_user_locks_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_user_locks_pk.sql:null:54c476c89a198fb497724bca11e84285c093687f:create

create sequence halo.seq_gom_process_master_user_locks_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

