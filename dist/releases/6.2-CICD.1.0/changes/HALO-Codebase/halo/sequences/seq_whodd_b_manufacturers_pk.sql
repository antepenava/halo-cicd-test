-- liquibase formatted sql
-- changeset HALO:1764328952687 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_manufacturers_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_manufacturers_pk.sql:null:a1f35c0ac70d353155c306823107926d38d4d085:create

create sequence halo.seq_whodd_b_manufacturers_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

