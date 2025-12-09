-- liquibase formatted sql
-- changeset HALODB:1764246580998 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_meddra_cluster_members.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_meddra_cluster_members.sql:null:84690cf076aad0aa8a2fb4c4a374623e3fa760f4:create

grant delete on halodb.vw_gom_meddra_cluster_members to halo;

grant insert on halodb.vw_gom_meddra_cluster_members to halo;

grant select on halodb.vw_gom_meddra_cluster_members to halo with grant option;

grant select on halodb.vw_gom_meddra_cluster_members to interface_datamart with grant option;

grant update on halodb.vw_gom_meddra_cluster_members to halo;

