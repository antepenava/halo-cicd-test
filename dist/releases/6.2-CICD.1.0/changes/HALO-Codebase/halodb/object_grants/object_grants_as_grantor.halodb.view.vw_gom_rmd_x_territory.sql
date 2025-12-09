-- liquibase formatted sql
-- changeset HALODB:1764246583209 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_rmd_x_territory.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_rmd_x_territory.sql:null:83b5ee94effb8f9ac737b05f3bef2d23676ee905:create

grant delete on halodb.vw_gom_rmd_x_territory to halo;

grant insert on halodb.vw_gom_rmd_x_territory to halo;

grant select on halodb.vw_gom_rmd_x_territory to halo with grant option;

grant select on halodb.vw_gom_rmd_x_territory to interface_datamart with grant option;

grant update on halodb.vw_gom_rmd_x_territory to halo;

