-- liquibase formatted sql
-- changeset HALO:1764328938404 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_list_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_list_delete_log_pk.sql:null:d0c95a50dcaa9417be03fe550f3b3e6283c96e5f:create

create sequence halo.seq_meddra_smq_list_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

