-- liquibase formatted sql
-- changeset HALO:1764328952392 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_link_korea_mpid_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_link_korea_mpid_pk.sql:null:c5081e6e5e9c5f30b43fde29d4ab3475fd7becca:create

create sequence halo.seq_whodd_b_link_korea_mpid_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

