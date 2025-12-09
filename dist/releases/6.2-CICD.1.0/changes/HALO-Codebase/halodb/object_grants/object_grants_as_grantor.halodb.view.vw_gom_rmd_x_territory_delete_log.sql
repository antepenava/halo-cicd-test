-- liquibase formatted sql
-- changeset HALODB:1764246583246 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_rmd_x_territory_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_rmd_x_territory_delete_log.sql:null:cf2592d66b00dd07b9c6b5f63bd058d1e3b1e166:create

grant delete on halodb.vw_gom_rmd_x_territory_delete_log to halo;

grant insert on halodb.vw_gom_rmd_x_territory_delete_log to halo;

grant select on halodb.vw_gom_rmd_x_territory_delete_log to halo with grant option;

grant select on halodb.vw_gom_rmd_x_territory_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_rmd_x_territory_delete_log to halo;

