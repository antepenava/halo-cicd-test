-- liquibase formatted sql
-- changeset HALODB:1764246594026 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_device_info_gmdn_cts_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_device_info_gmdn_cts_delete_log.sql:null:55689013eab215c47985846c26f5c209bef44c9f:create

grant delete on halodb.vw_mir_device_info_gmdn_cts_delete_log to halo;

grant insert on halodb.vw_mir_device_info_gmdn_cts_delete_log to halo;

grant select on halodb.vw_mir_device_info_gmdn_cts_delete_log to halo with grant option;

grant select on halodb.vw_mir_device_info_gmdn_cts_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_device_info_gmdn_cts_delete_log to halo;

