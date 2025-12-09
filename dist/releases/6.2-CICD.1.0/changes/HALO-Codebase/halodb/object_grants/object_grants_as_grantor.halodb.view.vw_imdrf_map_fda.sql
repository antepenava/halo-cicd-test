-- liquibase formatted sql
-- changeset HALODB:1764246587242 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_imdrf_map_fda.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_imdrf_map_fda.sql:null:2bc61459cc933567195267df112cd8d26b6cc889:create

grant delete on halodb.vw_imdrf_map_fda to halo;

grant insert on halodb.vw_imdrf_map_fda to halo;

grant select on halodb.vw_imdrf_map_fda to halo with grant option;

grant select on halodb.vw_imdrf_map_fda to interface_datamart with grant option;

grant update on halodb.vw_imdrf_map_fda to halo;

