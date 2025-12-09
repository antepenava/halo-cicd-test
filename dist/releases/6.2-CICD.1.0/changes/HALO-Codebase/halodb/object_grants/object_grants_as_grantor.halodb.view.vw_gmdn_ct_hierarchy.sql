-- liquibase formatted sql
-- changeset HALODB:1764246573376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_ct_hierarchy.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_ct_hierarchy.sql:null:8ec7a67d642a457ac193b490b9ef6286e7582225:create

grant delete on halodb.vw_gmdn_ct_hierarchy to halo;

grant insert on halodb.vw_gmdn_ct_hierarchy to halo;

grant select on halodb.vw_gmdn_ct_hierarchy to halo with grant option;

grant select on halodb.vw_gmdn_ct_hierarchy to interface_datamart with grant option;

grant update on halodb.vw_gmdn_ct_hierarchy to halo;

