-- liquibase formatted sql
-- changeset HALODB:1764246583174 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_rmd_x_rmm_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_rmd_x_rmm_delete_log.sql:null:4a9ce60b8be1e39fa9e3fb90b9738312d6521574:create

grant delete on halodb.vw_gom_rmd_x_rmm_delete_log to halo;

grant insert on halodb.vw_gom_rmd_x_rmm_delete_log to halo;

grant select on halodb.vw_gom_rmd_x_rmm_delete_log to halo with grant option;

grant select on halodb.vw_gom_rmd_x_rmm_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_rmd_x_rmm_delete_log to halo;

