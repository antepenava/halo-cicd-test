-- liquibase formatted sql
-- changeset HALO:1764328935464 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hlgt_pref_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hlgt_pref_term_pk.sql:null:809b522d75948b4309c83043f98391fe947c625f:create

create sequence halo.seq_meddra_hlgt_pref_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

