-- liquibase formatted sql
-- changeset HALO:1764328927345 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_g_k_2_3_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_g_k_2_3_r_delete_log_pk.sql:null:3180d37681b661888419dabd3055eb3f5fb6a0d4:create

create sequence halo.seq_gom_e2br3_g_k_2_3_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

