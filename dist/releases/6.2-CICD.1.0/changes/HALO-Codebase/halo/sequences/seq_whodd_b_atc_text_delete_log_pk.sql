-- liquibase formatted sql
-- changeset HALO:1764328951327 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_atc_text_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_atc_text_delete_log_pk.sql:null:46ebe24c536f1038fa85431f79905df01ff2517f:create

create sequence halo.seq_whodd_b_atc_text_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

