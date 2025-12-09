-- liquibase formatted sql
-- changeset HALO:1764328936611 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hlgt_pref_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hlgt_pref_term_delete_log_pk.sql:null:d1e1ffae41602ae144f875615ca12d566b25c928:create

create sequence halo.seq_meddra_seq_hlgt_pref_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

