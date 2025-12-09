-- liquibase formatted sql
-- changeset HALO:1764328958734 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_sdg_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_sdg_pk.sql:null:db1f4f50bec206631bacea001ed04b5bc0a0d06f:create

create sequence halo.seq_whodd_sdg_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000 order
nocycle nokeep noscale global;

