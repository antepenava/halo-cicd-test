-- liquibase formatted sql
-- changeset HALODB:1764246600142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_system_config.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_system_config.sql:null:b915d299888eb169848208606da379a8d657b999:create

grant delete on halodb.vw_system_config to halo;

grant insert on halodb.vw_system_config to halo;

grant select on halodb.vw_system_config to halo with grant option;

grant select on halodb.vw_system_config to interface_datamart with grant option;

grant update on halodb.vw_system_config to halo;

