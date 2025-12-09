-- liquibase formatted sql
-- changeset HALO:1764328935875 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_low_level_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_low_level_term_delete_log_pk.sql:null:f1d3b95d729eef9095e3620b16a9aaa0fe9eb467:create

create sequence halo.seq_meddra_low_level_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

