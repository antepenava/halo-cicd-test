-- liquibase formatted sql
-- changeset HALO:1764328951198 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_atc_classification_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_atc_classification_pk.sql:null:a6e45644a67b862d79a8daddd3eb17a5bb40c786:create

create sequence halo.seq_whodd_b_atc_classification_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

