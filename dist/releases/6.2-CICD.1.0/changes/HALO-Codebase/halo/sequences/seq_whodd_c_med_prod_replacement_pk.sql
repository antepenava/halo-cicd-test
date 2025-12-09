-- liquibase formatted sql
-- changeset HALO:1764328954584 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_med_prod_replacement_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_med_prod_replacement_pk.sql:null:1adb8139e2a4025f6f76bf7a766c5472811f188a:create

create sequence halo.seq_whodd_c_med_prod_replacement_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

