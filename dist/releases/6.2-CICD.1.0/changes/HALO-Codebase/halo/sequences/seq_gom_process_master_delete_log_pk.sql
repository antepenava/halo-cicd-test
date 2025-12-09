-- liquibase formatted sql
-- changeset HALO:1764328930671 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_master_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_master_delete_log_pk.sql:null:2b2677279f62600a6dce146895b410529c8f5d71:create

create sequence halo.seq_gom_process_master_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

