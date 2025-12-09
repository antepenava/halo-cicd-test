-- liquibase formatted sql
-- changeset HALO:1764328956999 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_unit_x_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_unit_x_cd_pk.sql:null:bb3931955649a9d0db90145f156ae89c70c2ed9f:create

create sequence halo.seq_whodd_c_unit_x_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

