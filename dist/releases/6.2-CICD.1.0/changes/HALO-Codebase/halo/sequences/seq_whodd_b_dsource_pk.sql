-- liquibase formatted sql
-- changeset HALO:1764328951905 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_dsource_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_dsource_pk.sql:null:1be38d4f9a4155c790897d22182e1ee994cecd4c:create

create sequence halo.seq_whodd_b_dsource_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

