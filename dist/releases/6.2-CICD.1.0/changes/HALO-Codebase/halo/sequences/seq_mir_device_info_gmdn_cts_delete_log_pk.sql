-- liquibase formatted sql
-- changeset HALO:1764328941002 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_info_gmdn_cts_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_info_gmdn_cts_delete_log_pk.sql:null:3c3288df99115d37147922cf08f0df5fe8cbeb9b:create

create sequence halo.seq_mir_device_info_gmdn_cts_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

