-- liquibase formatted sql
-- changeset HALO:1764328957065 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_unit_x_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_unit_x_delete_log_pk.sql:null:fe352ecc1badda073c5b2830e65445789a1eaae9:create

create sequence halo.seq_whodd_c_unit_x_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

