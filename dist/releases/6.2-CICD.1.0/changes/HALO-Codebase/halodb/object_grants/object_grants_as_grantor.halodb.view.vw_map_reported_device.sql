-- liquibase formatted sql
-- changeset HALODB:1764246589746 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_map_reported_device.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_map_reported_device.sql:null:ea3fc74597c7e853e9463b2b3028d4d96f9b48b5:create

grant delete on halodb.vw_map_reported_device to halo;

grant insert on halodb.vw_map_reported_device to halo;

grant select on halodb.vw_map_reported_device to halo with grant option;

grant select on halodb.vw_map_reported_device to interface_datamart with grant option;

grant update on halodb.vw_map_reported_device to halo;

