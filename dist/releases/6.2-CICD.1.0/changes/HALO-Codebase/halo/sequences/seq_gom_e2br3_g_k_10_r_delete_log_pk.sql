-- liquibase formatted sql
-- changeset HALO:1764328927280 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_g_k_10_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_g_k_10_r_delete_log_pk.sql:null:157a1121d1d4b64d9b8f0734c893011da02cf64d:create

create sequence halo.seq_gom_e2br3_g_k_10_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

