-- liquibase formatted sql
-- changeset HALODB:1764246582589 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_x_product_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_x_product_temp_audit.sql:null:dc43e5bd84d16554feb2f2462fbb2e236de66c35:create

grant delete on halodb.vw_gom_process_master_x_product_temp_audit to halo;

grant insert on halodb.vw_gom_process_master_x_product_temp_audit to halo;

grant select on halodb.vw_gom_process_master_x_product_temp_audit to halo with grant option;

grant select on halodb.vw_gom_process_master_x_product_temp_audit to interface_datamart with grant option;

grant update on halodb.vw_gom_process_master_x_product_temp_audit to halo;

