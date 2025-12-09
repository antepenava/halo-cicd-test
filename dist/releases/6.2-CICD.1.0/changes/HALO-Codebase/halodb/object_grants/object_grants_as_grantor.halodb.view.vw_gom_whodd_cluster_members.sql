-- liquibase formatted sql
-- changeset HALODB:1764246585243 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_whodd_cluster_members.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_whodd_cluster_members.sql:null:842419f9792f32269af4564b646bfe1235ae3a0d:create

grant delete on halodb.vw_gom_whodd_cluster_members to halo;

grant insert on halodb.vw_gom_whodd_cluster_members to halo;

grant select on halodb.vw_gom_whodd_cluster_members to halo with grant option;

grant select on halodb.vw_gom_whodd_cluster_members to interface_datamart with grant option;

grant update on halodb.vw_gom_whodd_cluster_members to halo;

