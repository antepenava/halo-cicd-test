-- liquibase formatted sql
-- changeset HALO:1764328953683 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_ingredient_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_ingredient_delete_log_pk.sql:null:19bd9bc0b1cb5a364ed0260fd5e9fc055b00b7ed:create

create sequence halo.seq_whodd_c_ingredient_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

