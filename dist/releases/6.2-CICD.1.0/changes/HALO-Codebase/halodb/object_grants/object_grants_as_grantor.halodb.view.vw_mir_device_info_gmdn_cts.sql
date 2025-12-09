-- liquibase formatted sql
-- changeset HALODB:1764246593985 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_device_info_gmdn_cts.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_device_info_gmdn_cts.sql:null:19f5b654c0d1b8eba5dbc200806787543bd947a8:create

grant delete on halodb.vw_mir_device_info_gmdn_cts to halo;

grant insert on halodb.vw_mir_device_info_gmdn_cts to halo;

grant select on halodb.vw_mir_device_info_gmdn_cts to halo with grant option;

grant select on halodb.vw_mir_device_info_gmdn_cts to interface_datamart with grant option;

grant update on halodb.vw_mir_device_info_gmdn_cts to halo;

