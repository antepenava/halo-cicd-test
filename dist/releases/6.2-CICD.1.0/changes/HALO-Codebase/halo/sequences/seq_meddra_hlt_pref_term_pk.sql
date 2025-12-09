-- liquibase formatted sql
-- changeset HALO:1764328935697 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hlt_pref_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hlt_pref_term_pk.sql:null:cbaef79435dde2a7c7850f5028aba6307d69f484:create

create sequence halo.seq_meddra_hlt_pref_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

