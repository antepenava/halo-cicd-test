-- liquibase formatted sql
-- changeset HALODB:1764246585280 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_whodd_cluster_pairs.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_whodd_cluster_pairs.sql:null:fd7daba3a00df7ab91f45ac827f82b32b76267d2:create

grant delete on halodb.vw_gom_whodd_cluster_pairs to halo;

grant insert on halodb.vw_gom_whodd_cluster_pairs to halo;

grant select on halodb.vw_gom_whodd_cluster_pairs to halo with grant option;

grant select on halodb.vw_gom_whodd_cluster_pairs to interface_datamart with grant option;

grant update on halodb.vw_gom_whodd_cluster_pairs to halo;

