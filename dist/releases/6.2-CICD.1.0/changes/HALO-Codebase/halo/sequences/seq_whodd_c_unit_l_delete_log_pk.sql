-- liquibase formatted sql
-- changeset HALO:1764328956811 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_unit_l_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_unit_l_delete_log_pk.sql:null:2836ee8a6fa2f4ad28a5c7859259233a7c9938a1:create

create sequence halo.seq_whodd_c_unit_l_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

