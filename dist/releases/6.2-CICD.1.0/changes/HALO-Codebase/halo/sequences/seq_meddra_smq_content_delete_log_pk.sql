-- liquibase formatted sql
-- changeset HALO:1764328938277 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_smq_content_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_smq_content_delete_log_pk.sql:null:72f97e0bdd343b1309dc9fa82882642e20112b4d:create

create sequence halo.seq_meddra_smq_content_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

