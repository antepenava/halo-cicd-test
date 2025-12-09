-- liquibase formatted sql
-- changeset HALODB:1764246593809 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_device_info.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_device_info.sql:null:9336667f0d124a1a81f48b9f40e05b355eb67988:create

grant delete on halodb.vw_mir_device_info to halo;

grant insert on halodb.vw_mir_device_info to halo;

grant select on halodb.vw_mir_device_info to halo with grant option;

grant select on halodb.vw_mir_device_info to interface_datamart with grant option;

grant update on halodb.vw_mir_device_info to halo;

