-- liquibase formatted sql
-- changeset HALO:1764328939166 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_to_icd_load_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_to_icd_load_pk.sql:null:720a9e328503e68919c34253d3c98e695c3f36d3:create

create sequence halo.seq_meddra_to_icd_load_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

