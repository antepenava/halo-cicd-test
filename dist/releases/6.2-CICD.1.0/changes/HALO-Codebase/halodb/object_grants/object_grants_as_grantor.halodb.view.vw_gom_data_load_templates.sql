-- liquibase formatted sql
-- changeset HALODB:1764246575219 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_data_load_templates.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_data_load_templates.sql:null:a3846baf3cf13b6e9b0e097d07cec535d77904b4:create

grant delete on halodb.vw_gom_data_load_templates to halo;

grant insert on halodb.vw_gom_data_load_templates to halo;

grant select on halodb.vw_gom_data_load_templates to halo with grant option;

grant select on halodb.vw_gom_data_load_templates to interface_datamart with grant option;

grant update on halodb.vw_gom_data_load_templates to halo;

