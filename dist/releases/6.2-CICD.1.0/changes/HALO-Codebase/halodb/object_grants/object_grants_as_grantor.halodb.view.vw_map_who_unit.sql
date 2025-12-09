-- liquibase formatted sql
-- changeset HALODB:1764246589826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_map_who_unit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_map_who_unit.sql:null:0e3e468a6aae722a4d6c87e5e2603b532b4a2b11:create

grant delete on halodb.vw_map_who_unit to halo;

grant insert on halodb.vw_map_who_unit to halo;

grant select on halodb.vw_map_who_unit to halo with grant option;

grant select on halodb.vw_map_who_unit to interface_datamart with grant option;

grant update on halodb.vw_map_who_unit to halo;

