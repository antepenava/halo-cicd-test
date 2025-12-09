-- liquibase formatted sql
-- changeset HALO:1764328956874 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_unit_l_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_unit_l_pk.sql:null:adb1e34215135e14d1466881c6ce4c16d9939c2c:create

create sequence halo.seq_whodd_c_unit_l_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

