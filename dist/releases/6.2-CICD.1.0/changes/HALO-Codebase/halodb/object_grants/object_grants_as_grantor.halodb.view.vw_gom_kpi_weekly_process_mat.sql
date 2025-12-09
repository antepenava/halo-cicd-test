-- liquibase formatted sql
-- changeset HALODB:1764246580238 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_kpi_weekly_process_mat.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_kpi_weekly_process_mat.sql:null:eb3b99e6f315a05b05892fcf2a5d39f0b3fa9d0f:create

grant delete on halodb.vw_gom_kpi_weekly_process_mat to halo;

grant insert on halodb.vw_gom_kpi_weekly_process_mat to halo;

grant select on halodb.vw_gom_kpi_weekly_process_mat to halo with grant option;

grant select on halodb.vw_gom_kpi_weekly_process_mat to interface_datamart with grant option;

grant update on halodb.vw_gom_kpi_weekly_process_mat to halo;

