-- liquibase formatted sql
-- changeset HALO:1764328935995 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_pref_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_pref_term_delete_log_pk.sql:null:7df8bc38f79263b248f4ff59cf7f46903c9b5a86:create

create sequence halo.seq_meddra_pref_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

