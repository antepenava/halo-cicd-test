-- liquibase formatted sql
-- changeset HALODB:1764246593607 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_device_class_ivdr.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_device_class_ivdr.sql:null:1f2431a01c7fa6b8716327c5f33d48c6a5e61cd8:create

grant delete on halodb.vw_mir_device_class_ivdr to halo;

grant insert on halodb.vw_mir_device_class_ivdr to halo;

grant select on halodb.vw_mir_device_class_ivdr to halo with grant option;

grant select on halodb.vw_mir_device_class_ivdr to interface_datamart with grant option;

grant update on halodb.vw_mir_device_class_ivdr to halo;

