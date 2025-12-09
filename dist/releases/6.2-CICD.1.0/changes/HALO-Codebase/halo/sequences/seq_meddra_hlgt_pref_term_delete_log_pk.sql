-- liquibase formatted sql
-- changeset HALO:1764328935404 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hlgt_pref_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hlgt_pref_term_delete_log_pk.sql:null:0469d586af1ea576ce1eee454112309c84a78db7:create

create sequence halo.seq_meddra_hlgt_pref_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

