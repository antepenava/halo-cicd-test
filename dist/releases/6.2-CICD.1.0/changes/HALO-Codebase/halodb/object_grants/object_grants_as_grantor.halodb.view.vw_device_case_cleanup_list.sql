-- liquibase formatted sql
-- changeset HALODB:1764246572990 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_device_case_cleanup_list.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_device_case_cleanup_list.sql:null:9e827753441ed0d249bc675efb3589e8c92dbc5f:create

grant delete on halodb.vw_device_case_cleanup_list to halo;

grant insert on halodb.vw_device_case_cleanup_list to halo;

grant select on halodb.vw_device_case_cleanup_list to halo with grant option;

grant select on halodb.vw_device_case_cleanup_list to interface_datamart with grant option;

grant update on halodb.vw_device_case_cleanup_list to halo;

