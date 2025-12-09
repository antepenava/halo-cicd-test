-- liquibase formatted sql
-- changeset HALO:1764328954257 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_link_korea_version_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_link_korea_version_pk.sql:null:3b0d279b93a6f50d3d006fc63610fc8fd14e3bf5:create

create sequence halo.seq_whodd_c_link_korea_version_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

