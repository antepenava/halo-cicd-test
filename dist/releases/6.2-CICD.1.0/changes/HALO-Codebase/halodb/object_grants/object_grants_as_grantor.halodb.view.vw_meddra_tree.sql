-- liquibase formatted sql
-- changeset HALODB:1764246592678 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_meddra_tree.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_meddra_tree.sql:null:f00690119b3cab95e6efc70192edcc13231b1062:create

grant delete on halodb.vw_meddra_tree to halo;

grant insert on halodb.vw_meddra_tree to halo;

grant select on halodb.vw_meddra_tree to halo;

grant select on halodb.vw_meddra_tree to interface_datamart with grant option;

grant update on halodb.vw_meddra_tree to halo;

