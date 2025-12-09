-- liquibase formatted sql
-- changeset HALODB:1764246587761 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_device_class.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_device_class.sql:null:ff0bb06ebc8971e753351abdea1fdfc6063dc4db:create

grant delete on halodb.vw_lk_mir_device_class to halo;

grant insert on halodb.vw_lk_mir_device_class to halo;

grant select on halodb.vw_lk_mir_device_class to halo with grant option;

grant select on halodb.vw_lk_mir_device_class to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_device_class to halo;

