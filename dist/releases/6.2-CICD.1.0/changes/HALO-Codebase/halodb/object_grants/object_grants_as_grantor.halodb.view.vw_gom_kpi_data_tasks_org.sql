-- liquibase formatted sql
-- changeset HALODB:1764246580196 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_kpi_data_tasks_org.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_kpi_data_tasks_org.sql:null:8e0e5b432f6277791f4619d77f8ca701e91fd221:create

grant delete on halodb.vw_gom_kpi_data_tasks_org to halo;

grant insert on halodb.vw_gom_kpi_data_tasks_org to halo;

grant select on halodb.vw_gom_kpi_data_tasks_org to halo with grant option;

grant select on halodb.vw_gom_kpi_data_tasks_org to interface_datamart with grant option;

grant update on halodb.vw_gom_kpi_data_tasks_org to halo;

