-- liquibase formatted sql
-- changeset HALO:1764328954125 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_link_korea_mpid_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_link_korea_mpid_pk.sql:null:88d4bf3377ab0698f97af233a55d9d98060dba8c:create

create sequence halo.seq_whodd_c_link_korea_mpid_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

