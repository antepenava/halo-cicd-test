-- liquibase formatted sql
-- changeset HALO:1764328935639 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hlt_pref_term_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hlt_pref_term_delete_log_pk.sql:null:b7435cf34a77b47859c7cac8433d68303decac3e:create

create sequence halo.seq_meddra_hlt_pref_term_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

