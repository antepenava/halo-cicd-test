-- liquibase formatted sql
-- changeset HALODB:1764246572516 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.gom_kpi_weekly_process.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.gom_kpi_weekly_process.sql:null:a730311ecd5406114fac9c3965822400d6a48264:create

grant delete on halodb.gom_kpi_weekly_process to halo;

grant insert on halodb.gom_kpi_weekly_process to halo;

grant select on halodb.gom_kpi_weekly_process to halo;

grant select on halodb.gom_kpi_weekly_process to interface_datamart with grant option;

grant update on halodb.gom_kpi_weekly_process to halo;

