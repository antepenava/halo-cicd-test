-- liquibase formatted sql
-- changeset HALO:1764328956742 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_unit_l_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_unit_l_cd_pk.sql:null:aaa77a07ee88a15f906afc4b028cbb6265085127:create

create sequence halo.seq_whodd_c_unit_l_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

