-- liquibase formatted sql
-- changeset HALODB:1764246587271 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_imdrf_map_fda_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_imdrf_map_fda_load.sql:null:a0ff33d57b4866742ea8dc5c2c834dcaa5f81bd2:create

grant select on halodb.vw_imdrf_map_fda_load to halo;

grant select on halodb.vw_imdrf_map_fda_load to interface_datamart with grant option;

