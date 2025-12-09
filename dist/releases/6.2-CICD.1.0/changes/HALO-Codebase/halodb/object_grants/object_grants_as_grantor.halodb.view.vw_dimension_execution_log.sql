-- liquibase formatted sql
-- changeset HALODB:1764246573060 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_dimension_execution_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_dimension_execution_log.sql:null:07e8d1d685e57cb95ea6cc602305c625f97dbc6f:create

grant delete on halodb.vw_dimension_execution_log to halo;

grant insert on halodb.vw_dimension_execution_log to halo;

grant select on halodb.vw_dimension_execution_log to halo with grant option;

grant select on halodb.vw_dimension_execution_log to interface_datamart with grant option;

grant update on halodb.vw_dimension_execution_log to halo;

