-- liquibase formatted sql
-- changeset HALO:1764328927408 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_g_k_4_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_g_k_4_r_delete_log_pk.sql:null:b320315a23de1ed9cf9d04c4e4b4b6fafe30319e:create

create sequence halo.seq_gom_e2br3_g_k_4_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

