-- liquibase formatted sql
-- changeset HALODB:1764246575853 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_device_comm_import_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_device_comm_import_log.sql:null:62916e98478f1b784af047b2466770ed9fe6128f:create

grant delete on halodb.vw_gom_device_comm_import_log to halo;

grant insert on halodb.vw_gom_device_comm_import_log to halo;

grant select on halodb.vw_gom_device_comm_import_log to halo with grant option;

grant select on halodb.vw_gom_device_comm_import_log to interface_datamart with grant option;

grant update on halodb.vw_gom_device_comm_import_log to halo;

