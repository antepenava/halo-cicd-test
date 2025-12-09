-- liquibase formatted sql
-- changeset HALODB:1764246579519 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_form_configuration.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_form_configuration.sql:null:d3e53a732e7a3fabc9970329cb0c69e4d29d508a:create

grant delete on halodb.vw_gom_form_configuration to halo;

grant insert on halodb.vw_gom_form_configuration to halo;

grant select on halodb.vw_gom_form_configuration to halo with grant option;

grant select on halodb.vw_gom_form_configuration to interface_datamart with grant option;

grant update on halodb.vw_gom_form_configuration to halo;

