-- liquibase formatted sql
-- changeset HALODB:1764246582540 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_process_master_x_product_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_process_master_x_product_delete_log.sql:null:eefea4696b7bd73e0add8d458f8d62936c5606f5:create

grant delete on halodb.vw_gom_process_master_x_product_delete_log to halo;

grant insert on halodb.vw_gom_process_master_x_product_delete_log to halo;

grant select on halodb.vw_gom_process_master_x_product_delete_log to halo with grant option;

grant select on halodb.vw_gom_process_master_x_product_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_process_master_x_product_delete_log to halo;

