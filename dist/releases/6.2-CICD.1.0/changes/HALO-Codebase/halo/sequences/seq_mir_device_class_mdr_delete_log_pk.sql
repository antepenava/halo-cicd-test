-- liquibase formatted sql
-- changeset HALO:1764328940718 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_class_mdr_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_class_mdr_delete_log_pk.sql:null:7d3e94cfb3a210abdd9aaac2b9c8638d2bc64463:create

create sequence halo.seq_mir_device_class_mdr_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

