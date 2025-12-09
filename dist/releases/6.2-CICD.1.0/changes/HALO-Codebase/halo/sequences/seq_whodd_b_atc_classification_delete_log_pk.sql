-- liquibase formatted sql
-- changeset HALO:1764328951137 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_atc_classification_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_atc_classification_delete_log_pk.sql:null:9e5a5e9a40b2d0fc67fdb78bf3036f7f0e44ac4f:create

create sequence halo.seq_whodd_b_atc_classification_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

