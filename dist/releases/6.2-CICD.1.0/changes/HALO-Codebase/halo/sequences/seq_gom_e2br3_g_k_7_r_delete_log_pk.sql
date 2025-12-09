-- liquibase formatted sql
-- changeset HALO:1764328927471 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_g_k_7_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_g_k_7_r_delete_log_pk.sql:null:820bfeef059627a3ca54ca0e0485582fb25ee1b2:create

create sequence halo.seq_gom_e2br3_g_k_7_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

