-- liquibase formatted sql
-- changeset HALODB:1764246573153 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_dimension_stage_error_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_dimension_stage_error_log.sql:null:a04e93c360540b9fa1aa2a8f29badceda9a8a651:create

grant delete on halodb.vw_dimension_stage_error_log to halo;

grant insert on halodb.vw_dimension_stage_error_log to halo;

grant select on halodb.vw_dimension_stage_error_log to halo with grant option;

grant select on halodb.vw_dimension_stage_error_log to interface_datamart with grant option;

grant update on halodb.vw_dimension_stage_error_log to halo;

