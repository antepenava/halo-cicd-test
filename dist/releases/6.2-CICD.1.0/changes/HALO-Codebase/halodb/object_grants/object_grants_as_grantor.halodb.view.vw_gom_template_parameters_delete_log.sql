-- liquibase formatted sql
-- changeset HALODB:1764246583871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_template_parameters_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_template_parameters_delete_log.sql:null:96d3d12978ab01e781e858f4acd9d582d1a69882:create

grant delete on halodb.vw_gom_template_parameters_delete_log to halo;

grant insert on halodb.vw_gom_template_parameters_delete_log to halo;

grant select on halodb.vw_gom_template_parameters_delete_log to halo with grant option;

grant select on halodb.vw_gom_template_parameters_delete_log to interface_datamart with grant option;

grant update on halodb.vw_gom_template_parameters_delete_log to halo;

