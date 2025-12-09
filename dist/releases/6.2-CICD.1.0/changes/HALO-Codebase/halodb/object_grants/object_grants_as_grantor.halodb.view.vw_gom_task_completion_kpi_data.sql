-- liquibase formatted sql
-- changeset HALODB:1764246583779 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_task_completion_kpi_data.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_task_completion_kpi_data.sql:null:42411daf9870addfc04c943297ae5b692a3f40b5:create

grant delete on halodb.vw_gom_task_completion_kpi_data to halo;

grant insert on halodb.vw_gom_task_completion_kpi_data to halo;

grant select on halodb.vw_gom_task_completion_kpi_data to halo with grant option;

grant select on halodb.vw_gom_task_completion_kpi_data to interface_datamart with grant option;

grant update on halodb.vw_gom_task_completion_kpi_data to halo;

