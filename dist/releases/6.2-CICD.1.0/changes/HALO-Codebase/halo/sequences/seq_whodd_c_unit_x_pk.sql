-- liquibase formatted sql
-- changeset HALO:1764328957132 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_unit_x_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_unit_x_pk.sql:null:01028d25e15343c8938ac3a8507f10d3a73e9c74:create

create sequence halo.seq_whodd_c_unit_x_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

