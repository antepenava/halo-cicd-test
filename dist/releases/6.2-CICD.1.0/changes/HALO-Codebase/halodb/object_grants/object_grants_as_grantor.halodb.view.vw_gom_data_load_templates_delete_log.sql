-- liquibase formatted sql
-- changeset HALODB:1764246575260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_data_load_templates_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_data_load_templates_delete_log.sql:null:6d2a58c349a5d0f8c09c3197383049b90804b685:create

grant delete on halodb.vw_gom_data_load_templates_delete_log to halo;

grant insert on halodb.vw_gom_data_load_templates_delete_log to halo;

grant select on halodb.vw_gom_data_load_templates_delete_log to halo with grant option;

grant select on halodb.vw_gom_data_load_templates_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_data_load_templates_delete_log to halo;

