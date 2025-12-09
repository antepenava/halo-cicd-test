-- liquibase formatted sql
-- changeset HALO:1764328952284 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_link_korea_mpid_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_link_korea_mpid_cd_pk.sql:null:e251d8c3c5b998ebb12f0906c2f5bb5db4b81fe1:create

create sequence halo.seq_whodd_b_link_korea_mpid_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

