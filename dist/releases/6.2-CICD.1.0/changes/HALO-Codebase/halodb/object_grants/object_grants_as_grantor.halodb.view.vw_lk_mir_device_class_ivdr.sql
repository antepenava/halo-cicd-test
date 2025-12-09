-- liquibase formatted sql
-- changeset HALODB:1764246587823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_device_class_ivdr.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_device_class_ivdr.sql:null:511fa013a8498aad90e619e53f91d0ce17dbdb21:create

grant delete on halodb.vw_lk_mir_device_class_ivdr to halo;

grant insert on halodb.vw_lk_mir_device_class_ivdr to halo;

grant select on halodb.vw_lk_mir_device_class_ivdr to halo with grant option;

grant select on halodb.vw_lk_mir_device_class_ivdr to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_device_class_ivdr to halo;

