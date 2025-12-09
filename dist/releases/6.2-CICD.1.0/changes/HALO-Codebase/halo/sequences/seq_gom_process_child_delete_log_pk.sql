-- liquibase formatted sql
-- changeset HALO:1764328930378 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_process_child_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_process_child_delete_log_pk.sql:null:e12d448bdb6c1eba497d70539f82d5638e8dd466:create

create sequence halo.seq_gom_process_child_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

