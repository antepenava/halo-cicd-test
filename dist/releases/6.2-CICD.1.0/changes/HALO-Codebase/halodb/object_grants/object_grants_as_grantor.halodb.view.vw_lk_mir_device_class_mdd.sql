-- liquibase formatted sql
-- changeset HALODB:1764246587858 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_device_class_mdd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_device_class_mdd.sql:null:fa88842343b2191c5c637f4bb03235687f119b3d:create

grant delete on halodb.vw_lk_mir_device_class_mdd to halo;

grant insert on halodb.vw_lk_mir_device_class_mdd to halo;

grant select on halodb.vw_lk_mir_device_class_mdd to halo with grant option;

grant select on halodb.vw_lk_mir_device_class_mdd to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_device_class_mdd to halo;

