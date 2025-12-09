-- liquibase formatted sql
-- changeset HALO:1764328954916 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_pharm_form_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_pharm_form_delete_log_pk.sql:null:1c306797f4f8cce341d5f6b6d26f0138f4b4c54e:create

create sequence halo.seq_whodd_c_pharm_form_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

