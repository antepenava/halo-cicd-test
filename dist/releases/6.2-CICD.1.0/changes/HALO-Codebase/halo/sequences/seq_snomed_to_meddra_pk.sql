-- liquibase formatted sql
-- changeset HALO:1764328950462 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_snomed_to_meddra_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_snomed_to_meddra_pk.sql:null:dce828815800a4e10eb557b727ca922a18f2583b:create

create sequence halo.seq_snomed_to_meddra_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

