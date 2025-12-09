-- liquibase formatted sql
-- changeset HALODB:1764246583046 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_rmd_x_risk.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_rmd_x_risk.sql:null:2ff24543070c0100f3a6de1601e819513af3be35:create

grant delete on halodb.vw_gom_rmd_x_risk to halo;

grant insert on halodb.vw_gom_rmd_x_risk to halo;

grant select on halodb.vw_gom_rmd_x_risk to halo with grant option;

grant select on halodb.vw_gom_rmd_x_risk to interface_datamart with grant option;

grant update on halodb.vw_gom_rmd_x_risk to halo;

