-- liquibase formatted sql
-- changeset HALODB:1764246583087 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_rmd_x_risk_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_rmd_x_risk_delete_log.sql:null:0f15f80cf88c16b8005c18c79986607277295509:create

grant delete on halodb.vw_gom_rmd_x_risk_delete_log to halo;

grant insert on halodb.vw_gom_rmd_x_risk_delete_log to halo;

grant select on halodb.vw_gom_rmd_x_risk_delete_log to halo with grant option;

grant select on halodb.vw_gom_rmd_x_risk_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_rmd_x_risk_delete_log to halo;

