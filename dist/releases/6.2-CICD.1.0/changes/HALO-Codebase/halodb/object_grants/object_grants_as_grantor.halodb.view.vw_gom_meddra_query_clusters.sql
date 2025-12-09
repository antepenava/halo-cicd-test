-- liquibase formatted sql
-- changeset HALODB:1764246581136 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_meddra_query_clusters.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_meddra_query_clusters.sql:null:5ce2a9b26e5f8f36fb2aa0ae75ec810e096867a2:create

grant delete on halodb.vw_gom_meddra_query_clusters to halo;

grant insert on halodb.vw_gom_meddra_query_clusters to halo;

grant select on halodb.vw_gom_meddra_query_clusters to halo with grant option;

grant select on halodb.vw_gom_meddra_query_clusters to interface_datamart with grant option;

grant update on halodb.vw_gom_meddra_query_clusters to halo;

