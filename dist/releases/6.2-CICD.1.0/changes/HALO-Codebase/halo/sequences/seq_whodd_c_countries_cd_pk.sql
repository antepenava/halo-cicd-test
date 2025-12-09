-- liquibase formatted sql
-- changeset HALO:1764328953345 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_countries_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_countries_cd_pk.sql:null:e0aea1dca87782366e0fd9bcc4bb23b015346d7e:create

create sequence halo.seq_whodd_c_countries_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

