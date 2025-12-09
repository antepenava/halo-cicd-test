-- liquibase formatted sql
-- changeset HALODB:1764246573405 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gmdn_ct_hierarchy_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gmdn_ct_hierarchy_delete_log.sql:null:d979a498e87d2c664210522c827a1cd313c35af3:create

grant delete on halodb.vw_gmdn_ct_hierarchy_delete_log to halo;

grant insert on halodb.vw_gmdn_ct_hierarchy_delete_log to halo;

grant select on halodb.vw_gmdn_ct_hierarchy_delete_log to halo with grant option;

grant select on halodb.vw_gmdn_ct_hierarchy_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gmdn_ct_hierarchy_delete_log to halo;

