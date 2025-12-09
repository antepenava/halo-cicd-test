-- liquibase formatted sql
-- changeset HALO:1764328936965 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hlt_pref_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hlt_pref_term_delete_log_pk.sql:null:713cdce41f1183e055601864019fd1176d9d7b1f:create

create sequence halo.seq_meddra_seq_hlt_pref_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

