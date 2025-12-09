-- liquibase formatted sql
-- changeset HALO:1764328952749 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_med_prod_replacement_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_med_prod_replacement_pk.sql:null:9aa8c14d40b9b3beb5640e2a0ea2f0bc3ab37674:create

create sequence halo.seq_whodd_b_med_prod_replacement_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

