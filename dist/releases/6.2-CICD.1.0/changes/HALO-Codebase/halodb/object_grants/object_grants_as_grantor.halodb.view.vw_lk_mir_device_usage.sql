-- liquibase formatted sql
-- changeset HALODB:1764246587997 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_device_usage.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_device_usage.sql:null:503e5cc6f878b79fe9ac14f34bd6b9358eff28e5:create

grant delete on halodb.vw_lk_mir_device_usage to halo;

grant insert on halodb.vw_lk_mir_device_usage to halo;

grant select on halodb.vw_lk_mir_device_usage to halo with grant option;

grant select on halodb.vw_lk_mir_device_usage to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_device_usage to halo;

