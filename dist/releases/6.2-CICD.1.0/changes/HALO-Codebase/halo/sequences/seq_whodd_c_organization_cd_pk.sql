-- liquibase formatted sql
-- changeset HALO:1764328954654 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_organization_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_organization_cd_pk.sql:null:e00cc2ed4b113600831e5d24c1deb99c13be9c79:create

create sequence halo.seq_whodd_c_organization_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

