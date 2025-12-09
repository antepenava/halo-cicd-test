-- liquibase formatted sql
-- changeset HALO:1764328936053 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_pref_term_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_pref_term_pk.sql:null:e862ce8b2d88978f078cfade62b40602284e63c8:create

create sequence halo.seq_meddra_pref_term_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

