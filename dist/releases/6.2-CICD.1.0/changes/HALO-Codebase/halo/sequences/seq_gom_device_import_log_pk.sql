-- liquibase formatted sql
-- changeset HALO:1764328925078 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_device_import_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_device_import_log_pk.sql:null:4da1c2aba74a23127f26335d981edbd37282aa40:create

create sequence halo.seq_gom_device_import_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

