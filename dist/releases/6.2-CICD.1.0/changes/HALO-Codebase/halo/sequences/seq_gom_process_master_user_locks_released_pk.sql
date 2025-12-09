-- liquibase formatted sql
-- changeset HALO:1764328930989 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_user_locks_released_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_user_locks_released_pk.sql:null:22b2475269f89e9e316f716792eafb9efa7459bb:create

create sequence halo.seq_gom_process_master_user_locks_released_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

