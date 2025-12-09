-- liquibase formatted sql
-- changeset HALO:1764328939292 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_to_snomed_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_to_snomed_pk.sql:null:9adda5a583b4e5abc9f400a0b363fa98511ffae3:create

create sequence halo.seq_meddra_to_snomed_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

