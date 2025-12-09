-- liquibase formatted sql
-- changeset HALO:1764328951570 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_countries_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_countries_pk.sql:null:3a6ba286c9f91b35a3878b0c8f852c022624bf8a:create

create sequence halo.seq_whodd_b_countries_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

