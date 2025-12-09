-- liquibase formatted sql
-- changeset HALO:1764328936215 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_release_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_release_delete_log_pk.sql:null:9fa4ccce4bed0df08cbcbdf41e1d7a0900078c14:create

create sequence halo.seq_meddra_release_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

