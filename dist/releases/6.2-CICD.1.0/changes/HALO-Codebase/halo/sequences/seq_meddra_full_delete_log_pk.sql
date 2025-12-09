-- liquibase formatted sql
-- changeset HALO:1764328934960 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_full_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_full_delete_log_pk.sql:null:c7df90da4174195a22c37c2d5e4b6dceac33b2cc:create

create sequence halo.seq_meddra_full_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

