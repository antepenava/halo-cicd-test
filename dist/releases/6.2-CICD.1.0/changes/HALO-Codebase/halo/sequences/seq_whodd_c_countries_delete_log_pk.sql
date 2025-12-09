-- liquibase formatted sql
-- changeset HALO:1764328953414 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_countries_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_countries_delete_log_pk.sql:null:83d0820175f3386a9ddb5ad94f73eb0d99648753:create

create sequence halo.seq_whodd_c_countries_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

