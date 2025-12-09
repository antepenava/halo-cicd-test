-- liquibase formatted sql
-- changeset HALODB:1764246583281 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_rms_x_product.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_rms_x_product.sql:null:a1cd7461fbf351c70aa86c20c05ddd1b89149375:create

grant delete on halodb.vw_gom_rms_x_product to halo;

grant insert on halodb.vw_gom_rms_x_product to halo;

grant select on halodb.vw_gom_rms_x_product to halo with grant option;

grant select on halodb.vw_gom_rms_x_product to interface_datamart with grant option;

grant update on halodb.vw_gom_rms_x_product to halo;

