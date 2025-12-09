-- liquibase formatted sql
-- changeset HALODB:1764246581047 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_meddra_clusters.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_meddra_clusters.sql:null:efe2e58517511d71fae31bf853d82efb08457bc0:create

grant delete on halodb.vw_gom_meddra_clusters to halo;

grant insert on halodb.vw_gom_meddra_clusters to halo;

grant select on halodb.vw_gom_meddra_clusters to halo with grant option;

grant select on halodb.vw_gom_meddra_clusters to interface_datamart with grant option;

grant update on halodb.vw_gom_meddra_clusters to halo;

