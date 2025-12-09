-- liquibase formatted sql
-- changeset HALODB:1764246587304 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_imdrf_map_meddra.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_imdrf_map_meddra.sql:null:7f9aa0df380938efe6d0cc836445aaa0480152bc:create

grant delete on halodb.vw_imdrf_map_meddra to halo;

grant insert on halodb.vw_imdrf_map_meddra to halo;

grant select on halodb.vw_imdrf_map_meddra to halo with grant option;

grant select on halodb.vw_imdrf_map_meddra to interface_datamart with grant option;

grant update on halodb.vw_imdrf_map_meddra to halo;

