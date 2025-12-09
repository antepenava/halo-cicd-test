-- liquibase formatted sql
-- changeset HALO:1764328935522 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_meddra_hlt_pref_comp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_meddra_hlt_pref_comp_delete_log_pk.sql:null:0d1e9d2ce026ff3fb95c5e47165006f4e934eee9:create

create sequence halo.seq_meddra_hlt_pref_comp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

