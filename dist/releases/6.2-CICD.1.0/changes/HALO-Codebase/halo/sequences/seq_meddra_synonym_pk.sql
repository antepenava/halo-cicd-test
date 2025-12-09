-- liquibase formatted sql
-- changeset HALO:1764328939047 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_synonym_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_synonym_pk.sql:null:53e5868b1d40bb148a01686d9c9bcba9989cafbc:create

create sequence halo.seq_meddra_synonym_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

