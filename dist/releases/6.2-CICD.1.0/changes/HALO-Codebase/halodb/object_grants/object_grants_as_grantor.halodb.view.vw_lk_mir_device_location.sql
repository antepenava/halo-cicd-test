-- liquibase formatted sql
-- changeset HALODB:1764246587929 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_device_location.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_device_location.sql:null:f719129428cf3c1ccd3c3da39ebdfa3dbb65a8f8:create

grant delete on halodb.vw_lk_mir_device_location to halo;

grant insert on halodb.vw_lk_mir_device_location to halo;

grant select on halodb.vw_lk_mir_device_location to halo with grant option;

grant select on halodb.vw_lk_mir_device_location to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_device_location to halo;

