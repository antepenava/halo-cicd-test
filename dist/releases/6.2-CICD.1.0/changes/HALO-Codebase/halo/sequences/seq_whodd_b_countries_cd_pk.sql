-- liquibase formatted sql
-- changeset HALO:1764328951454 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_countries_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_countries_cd_pk.sql:null:e839d902f19bbe27edbab9dd4b5e33db2eada667:create

create sequence halo.seq_whodd_b_countries_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

