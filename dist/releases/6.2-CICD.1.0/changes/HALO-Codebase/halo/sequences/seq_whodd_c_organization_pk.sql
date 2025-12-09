-- liquibase formatted sql
-- changeset HALO:1764328954787 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_organization_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_organization_pk.sql:null:b7d781f597e56b4b67287a401c5436c6a642e1ed:create

create sequence halo.seq_whodd_c_organization_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

