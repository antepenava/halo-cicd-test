-- liquibase formatted sql
-- changeset HALO:1764328952019 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_ingredients_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_ingredients_delete_log_pk.sql:null:6f0503676708c082ebd4412edebec7a59e2553d9:create

create sequence halo.seq_whodd_b_ingredients_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

