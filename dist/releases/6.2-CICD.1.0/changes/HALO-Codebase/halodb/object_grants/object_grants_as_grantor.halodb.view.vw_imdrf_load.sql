-- liquibase formatted sql
-- changeset HALODB:1764246587211 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_imdrf_load.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_imdrf_load.sql:null:2fc920edd4403ceaaf81a2503e58aba33dddaf0f:create

grant delete on halodb.vw_imdrf_load to halo;

grant insert on halodb.vw_imdrf_load to halo;

grant select on halodb.vw_imdrf_load to halo;

grant select on halodb.vw_imdrf_load to interface_datamart with grant option;

grant update on halodb.vw_imdrf_load to halo;

