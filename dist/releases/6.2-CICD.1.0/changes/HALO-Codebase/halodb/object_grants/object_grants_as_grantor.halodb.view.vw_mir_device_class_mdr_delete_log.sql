-- liquibase formatted sql
-- changeset HALODB:1764246593763 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_device_class_mdr_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_device_class_mdr_delete_log.sql:null:f153046f85a8ad17be54207f50e7654e85b0ebc7:create

grant delete on halodb.vw_mir_device_class_mdr_delete_log to halo;

grant insert on halodb.vw_mir_device_class_mdr_delete_log to halo;

grant select on halodb.vw_mir_device_class_mdr_delete_log to halo with grant option;

grant select on halodb.vw_mir_device_class_mdr_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mir_device_class_mdr_delete_log to halo;

