-- liquibase formatted sql
-- changeset HALO:1764328952566 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_manufacturers_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_manufacturers_cd_pk.sql:null:9f7c9ef87b81af5ffc585340444d27e5b6019483:create

create sequence halo.seq_whodd_b_manufacturers_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

