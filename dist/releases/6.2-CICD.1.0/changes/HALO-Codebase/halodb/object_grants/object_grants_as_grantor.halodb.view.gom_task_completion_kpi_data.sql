-- liquibase formatted sql
-- changeset HALODB:1764246572547 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.gom_task_completion_kpi_data.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.gom_task_completion_kpi_data.sql:null:05616ad128c4d18dbe34eaa3b821ad97ed631131:create

grant select on halodb.gom_task_completion_kpi_data to halo;

grant select on halodb.gom_task_completion_kpi_data to interface_datamart with grant option;

