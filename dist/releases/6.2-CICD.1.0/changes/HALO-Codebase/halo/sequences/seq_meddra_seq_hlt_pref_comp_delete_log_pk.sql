-- liquibase formatted sql
-- changeset HALO:1764328936773 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_seq_hlt_pref_comp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_seq_hlt_pref_comp_delete_log_pk.sql:null:faee9a999418fea65fa4f9af41f42d1218da19b8:create

create sequence halo.seq_meddra_seq_hlt_pref_comp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 20 noorder nocycle nokeep noscale global;

