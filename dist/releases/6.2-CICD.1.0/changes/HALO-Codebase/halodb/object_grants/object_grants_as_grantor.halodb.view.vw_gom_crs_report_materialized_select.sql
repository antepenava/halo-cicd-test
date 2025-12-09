-- liquibase formatted sql
-- changeset HALODB:1764246574778 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_crs_report_materialized_select.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_crs_report_materialized_select.sql:null:5fa3612c87da5910f81435593278b595431dee44:create

grant delete on halodb.vw_gom_crs_report_materialized_select to halo;

grant insert on halodb.vw_gom_crs_report_materialized_select to halo;

grant select on halodb.vw_gom_crs_report_materialized_select to halo with grant option;

grant select on halodb.vw_gom_crs_report_materialized_select to interface_datamart with grant option;

grant update on halodb.vw_gom_crs_report_materialized_select to halo;

