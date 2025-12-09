-- liquibase formatted sql
-- changeset HALO:1764328927607 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_g_k_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_g_k_delete_log_pk.sql:null:0112d0ed6a11f05c17262e5bf9ded21a9db539a8:create

create sequence halo.seq_gom_e2br3_g_k_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

