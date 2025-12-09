-- liquibase formatted sql
-- changeset HALO:1764328937658 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_pref_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_pref_term_pk.sql:null:aeb98ee51fccb1d9d6da70ccf70a97e63aae8b29:create

create sequence halo.seq_meddra_seq_pref_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

