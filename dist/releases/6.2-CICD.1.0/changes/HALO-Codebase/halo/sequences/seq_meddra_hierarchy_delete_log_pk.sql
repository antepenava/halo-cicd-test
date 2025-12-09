-- liquibase formatted sql
-- changeset HALO:1764328935056 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hierarchy_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hierarchy_delete_log_pk.sql:null:2f9cb6aeabf32b3ea1091d6dc1e1358cfbf7053d:create

create sequence halo.seq_meddra_hierarchy_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

