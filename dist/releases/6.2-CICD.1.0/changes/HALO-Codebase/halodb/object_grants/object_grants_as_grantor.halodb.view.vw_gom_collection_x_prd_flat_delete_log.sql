-- liquibase formatted sql
-- changeset HALODB:1764246574733 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_collection_x_prd_flat_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_collection_x_prd_flat_delete_log.sql:null:e34b4e1567e3fcda85e08bdb1737f5fa9fc1c256:create

grant delete on halodb.vw_gom_collection_x_prd_flat_delete_log to halo;

grant insert on halodb.vw_gom_collection_x_prd_flat_delete_log to halo;

grant select on halodb.vw_gom_collection_x_prd_flat_delete_log to halo;

grant select on halodb.vw_gom_collection_x_prd_flat_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_collection_x_prd_flat_delete_log to halo;

