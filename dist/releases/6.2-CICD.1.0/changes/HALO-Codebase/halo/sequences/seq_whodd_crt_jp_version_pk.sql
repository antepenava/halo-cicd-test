-- liquibase formatted sql
-- changeset HALO:1764328958126 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_crt_jp_version_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_crt_jp_version_pk.sql:null:7724fca664562365e568f42a991e4f291514c0f2:create

create sequence halo.seq_whodd_crt_jp_version_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

