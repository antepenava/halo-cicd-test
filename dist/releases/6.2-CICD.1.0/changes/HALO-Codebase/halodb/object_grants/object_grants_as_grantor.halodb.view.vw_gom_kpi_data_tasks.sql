-- liquibase formatted sql
-- changeset HALODB:1764246580155 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_kpi_data_tasks.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_kpi_data_tasks.sql:null:8c907329e92bd9d8ad74d99fac5a299ec5129421:create

grant delete on halodb.vw_gom_kpi_data_tasks to halo;

grant insert on halodb.vw_gom_kpi_data_tasks to halo;

grant select on halodb.vw_gom_kpi_data_tasks to halo with grant option;

grant select on halodb.vw_gom_kpi_data_tasks to interface_datamart with grant option;

grant update on halodb.vw_gom_kpi_data_tasks to halo;

