-- liquibase formatted sql
-- changeset HALO:1764328938646 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_x_pt_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_x_pt_delete_log_pk.sql:null:76b0f8f57b121f114bee527ae52fc1a3b31f989c:create

create sequence halo.seq_meddra_smq_x_pt_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

