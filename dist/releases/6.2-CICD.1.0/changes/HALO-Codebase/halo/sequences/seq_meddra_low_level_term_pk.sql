-- liquibase formatted sql
-- changeset HALO:1764328935931 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_low_level_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_low_level_term_pk.sql:null:64d44b37cc7831ffa81957176e962142e61043ff:create

create sequence halo.seq_meddra_low_level_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

