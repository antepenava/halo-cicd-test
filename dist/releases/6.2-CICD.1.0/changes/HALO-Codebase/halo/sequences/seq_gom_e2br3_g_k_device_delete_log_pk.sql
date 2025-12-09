-- liquibase formatted sql
-- changeset HALO:1764328927677 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_g_k_device_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_g_k_device_delete_log_pk.sql:null:ce3d6b8914a929839cf81aef7f563da5368a1928:create

create sequence halo.seq_gom_e2br3_g_k_device_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

