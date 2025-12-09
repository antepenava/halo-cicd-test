-- liquibase formatted sql
-- changeset HALODB:1764246582496 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_x_product.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_x_product.sql:null:928c95c7c8489ffbfd366c592fd7d6d2ed0d4f5c:create

grant delete on halodb.vw_gom_process_master_x_product to halo;

grant insert on halodb.vw_gom_process_master_x_product to halo;

grant select on halodb.vw_gom_process_master_x_product to halo with grant option;

grant select on halodb.vw_gom_process_master_x_product to interface_datamart with grant option;

grant update on halodb.vw_gom_process_master_x_product to halo;

