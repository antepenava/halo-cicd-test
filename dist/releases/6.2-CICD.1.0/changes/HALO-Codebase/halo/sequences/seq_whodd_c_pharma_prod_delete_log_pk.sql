-- liquibase formatted sql
-- changeset HALO:1764328955146 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_pharma_prod_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_pharma_prod_delete_log_pk.sql:null:5c82d6b3cb036fea94566424c1c25adc8d6922aa:create

create sequence halo.seq_whodd_c_pharma_prod_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

