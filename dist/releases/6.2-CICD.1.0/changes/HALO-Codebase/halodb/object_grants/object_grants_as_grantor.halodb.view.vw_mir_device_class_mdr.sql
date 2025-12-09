-- liquibase formatted sql
-- changeset HALODB:1764246593719 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_device_class_mdr.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_device_class_mdr.sql:null:42037c51ea2e3bb3dd1df4ffcf3f544ead5a448d:create

grant delete on halodb.vw_mir_device_class_mdr to halo;

grant insert on halodb.vw_mir_device_class_mdr to halo;

grant select on halodb.vw_mir_device_class_mdr to halo with grant option;

grant select on halodb.vw_mir_device_class_mdr to interface_datamart with grant option;

grant update on halodb.vw_mir_device_class_mdr to halo;

