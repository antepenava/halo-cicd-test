-- liquibase formatted sql
-- changeset HALODB:1764246583317 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_rms_x_product_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_rms_x_product_delete_log.sql:null:1cd3b9158e247a07bdc676f3eec7e26f52f2fe15:create

grant delete on halodb.vw_gom_rms_x_product_delete_log to halo;

grant insert on halodb.vw_gom_rms_x_product_delete_log to halo;

grant select on halodb.vw_gom_rms_x_product_delete_log to halo with grant option;

grant select on halodb.vw_gom_rms_x_product_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_rms_x_product_delete_log to halo;

