-- liquibase formatted sql
-- changeset HALODB:1764246590464 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_hierarchy.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_hierarchy.sql:null:c4e7355c081bde633b205ea567a13064634c6ca2:create

grant delete on halodb.vw_meddra_hierarchy to halo;

grant insert on halodb.vw_meddra_hierarchy to halo;

grant select on halodb.vw_meddra_hierarchy to halo with grant option;

grant select on halodb.vw_meddra_hierarchy to interface_datamart with grant option;

grant update on halodb.vw_meddra_hierarchy to halo;

