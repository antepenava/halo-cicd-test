-- liquibase formatted sql
-- changeset HALO:1764328956672 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_unit_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_unit_delete_log_pk.sql:null:1ec6364fcaa43a9e29547094ba066ac26658083b:create

create sequence halo.seq_whodd_c_unit_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

