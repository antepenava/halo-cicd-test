-- liquibase formatted sql
-- changeset HALO:1764328951071 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_atc_classification_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_atc_classification_cd_pk.sql:null:56630c9f226c2b41d19aad05e5652337edef51c2:create

create sequence halo.seq_whodd_b_atc_classification_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

