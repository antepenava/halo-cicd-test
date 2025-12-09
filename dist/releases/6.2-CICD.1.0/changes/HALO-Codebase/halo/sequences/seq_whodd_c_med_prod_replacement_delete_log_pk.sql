-- liquibase formatted sql
-- changeset HALO:1764328954515 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_med_prod_replacement_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_med_prod_replacement_delete_log_pk.sql:null:2b1bf48a4bdb96bbbaefaf6ad3f894be645153db:create

create sequence halo.seq_whodd_c_med_prod_replacement_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 order nocycle nokeep noscale global;

