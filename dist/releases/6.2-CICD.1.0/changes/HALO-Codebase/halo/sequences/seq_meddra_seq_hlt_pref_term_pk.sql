-- liquibase formatted sql
-- changeset HALO:1764328937039 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hlt_pref_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hlt_pref_term_pk.sql:null:7b3bc47bcf95d881276345e6c6b28677e086ffff:create

create sequence halo.seq_meddra_seq_hlt_pref_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

