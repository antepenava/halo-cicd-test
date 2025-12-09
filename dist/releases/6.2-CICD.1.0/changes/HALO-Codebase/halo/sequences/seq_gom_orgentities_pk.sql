-- liquibase formatted sql
-- changeset HALO:1764328930101 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_orgentities_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_orgentities_pk.sql:null:34aa59645aa3a47181d045e133a4a9a711d3f6eb:create

create sequence halo.seq_gom_orgentities_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

