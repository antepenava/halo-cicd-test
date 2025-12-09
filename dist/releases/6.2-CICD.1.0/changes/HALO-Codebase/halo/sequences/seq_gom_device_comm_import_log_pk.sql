-- liquibase formatted sql
-- changeset HALO:1764328925002 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_device_comm_import_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_device_comm_import_log_pk.sql:null:5a073dfcaa5edfb2d1ea14f80cab397c6dce9a82:create

create sequence halo.seq_gom_device_comm_import_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

