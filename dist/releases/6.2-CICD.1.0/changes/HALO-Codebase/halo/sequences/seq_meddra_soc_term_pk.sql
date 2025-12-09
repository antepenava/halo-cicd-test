-- liquibase formatted sql
-- changeset HALO:1764328938941 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_soc_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_soc_term_pk.sql:null:c4c736e050bcd5ff9dd48c20b53497e148344c0e:create

create sequence halo.seq_meddra_soc_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

