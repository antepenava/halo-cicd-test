-- liquibase formatted sql
-- changeset HALO:1764328951514 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_countries_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_countries_delete_log_pk.sql:null:059a10f7a6f621a7b315092ee264dd3d40748f62:create

create sequence halo.seq_whodd_b_countries_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

