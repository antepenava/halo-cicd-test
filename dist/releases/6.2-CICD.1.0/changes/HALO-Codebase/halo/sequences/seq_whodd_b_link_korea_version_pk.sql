-- liquibase formatted sql
-- changeset HALO:1764328952509 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_link_korea_version_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_link_korea_version_pk.sql:null:26f4e0373f6f5e80fb3096a9aa7b6e3eae79e9a6:create

create sequence halo.seq_whodd_b_link_korea_version_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

