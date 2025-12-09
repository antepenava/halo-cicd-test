-- liquibase formatted sql
-- changeset HALO:1764328951849 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_dsource_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_dsource_delete_log_pk.sql:null:6cc9c566104a17c2cfb97e8d1b1226b6f943a5f8:create

create sequence halo.seq_whodd_b_dsource_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

