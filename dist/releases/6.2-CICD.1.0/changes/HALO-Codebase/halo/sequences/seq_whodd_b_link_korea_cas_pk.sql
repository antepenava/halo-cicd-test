-- liquibase formatted sql
-- changeset HALO:1764328952232 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_link_korea_cas_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_link_korea_cas_pk.sql:null:d3552f8b540e99d71ce3c7a46a61a0795d014c8e:create

create sequence halo.seq_whodd_b_link_korea_cas_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

