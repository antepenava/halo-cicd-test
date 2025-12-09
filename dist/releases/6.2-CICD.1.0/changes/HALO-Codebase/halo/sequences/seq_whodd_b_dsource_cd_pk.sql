-- liquibase formatted sql
-- changeset HALO:1764328951792 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_dsource_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_dsource_cd_pk.sql:null:e2faba96d12601b16e3c90d4a48c2bd24201577b:create

create sequence halo.seq_whodd_b_dsource_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

