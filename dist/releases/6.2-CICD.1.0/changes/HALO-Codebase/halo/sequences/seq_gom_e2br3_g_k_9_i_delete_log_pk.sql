-- liquibase formatted sql
-- changeset HALO:1764328927542 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_g_k_9_i_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_g_k_9_i_delete_log_pk.sql:null:7996bf4b89d69aaa9dfff06ccba5ae77d4838ebd:create

create sequence halo.seq_gom_e2br3_g_k_9_i_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

