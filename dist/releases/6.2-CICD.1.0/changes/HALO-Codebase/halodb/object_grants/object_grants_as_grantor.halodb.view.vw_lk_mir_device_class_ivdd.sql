-- liquibase formatted sql
-- changeset HALODB:1764246587792 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_device_class_ivdd.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_device_class_ivdd.sql:null:24b91b6ae790792f96b78f3f9cf9f051c43b0896:create

grant delete on halodb.vw_lk_mir_device_class_ivdd to halo;

grant insert on halodb.vw_lk_mir_device_class_ivdd to halo;

grant select on halodb.vw_lk_mir_device_class_ivdd to halo with grant option;

grant select on halodb.vw_lk_mir_device_class_ivdd to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_device_class_ivdd to halo;

