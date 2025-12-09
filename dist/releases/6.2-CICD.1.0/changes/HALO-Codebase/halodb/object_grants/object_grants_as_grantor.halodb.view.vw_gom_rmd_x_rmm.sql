-- liquibase formatted sql
-- changeset HALODB:1764246583134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_rmd_x_rmm.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_rmd_x_rmm.sql:null:8d070d3fe5815be0a4dfecd17f1f99bd24e01d5a:create

grant delete on halodb.vw_gom_rmd_x_rmm to halo;

grant insert on halodb.vw_gom_rmd_x_rmm to halo;

grant select on halodb.vw_gom_rmd_x_rmm to halo with grant option;

grant select on halodb.vw_gom_rmd_x_rmm to interface_datamart with grant option;

grant update on halodb.vw_gom_rmd_x_rmm to halo;

