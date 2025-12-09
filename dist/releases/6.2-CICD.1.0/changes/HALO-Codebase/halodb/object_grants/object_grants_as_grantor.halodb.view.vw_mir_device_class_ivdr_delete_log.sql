-- liquibase formatted sql
-- changeset HALODB:1764246593663 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_device_class_ivdr_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_device_class_ivdr_delete_log.sql:null:60b5b14eac9bdfb7cde65600c47c36a4b2f23909:create

grant delete on halodb.vw_mir_device_class_ivdr_delete_log to halo;

grant insert on halodb.vw_mir_device_class_ivdr_delete_log to halo;

grant select on halodb.vw_mir_device_class_ivdr_delete_log to halo with grant option;

grant select on halodb.vw_mir_device_class_ivdr_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_device_class_ivdr_delete_log to halo;

