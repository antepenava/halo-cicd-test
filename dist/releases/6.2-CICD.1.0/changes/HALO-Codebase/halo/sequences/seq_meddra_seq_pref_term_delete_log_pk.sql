-- liquibase formatted sql
-- changeset HALO:1764328937571 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_pref_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_pref_term_delete_log_pk.sql:null:68b39fde5853e4058449541694a8bf7a7d711425:create

create sequence halo.seq_meddra_seq_pref_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

