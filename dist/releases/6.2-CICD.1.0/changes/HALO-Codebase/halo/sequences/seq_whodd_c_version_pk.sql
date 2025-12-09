-- liquibase formatted sql
-- changeset HALO:1764328957256 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_version_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_version_pk.sql:null:1ee1cadf369cb6f06b341fdeb47f9f33754d097f:create

create sequence halo.seq_whodd_c_version_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

