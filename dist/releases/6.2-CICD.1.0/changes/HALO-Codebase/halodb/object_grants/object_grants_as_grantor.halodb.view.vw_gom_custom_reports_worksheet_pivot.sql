-- liquibase formatted sql
-- changeset HALODB:1764246574991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_pivot.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_pivot.sql:null:fbbe12b2a6373b6d95c13729133176a196952548:create

grant delete on halodb.vw_gom_custom_reports_worksheet_pivot to halo;

grant insert on halodb.vw_gom_custom_reports_worksheet_pivot to halo;

grant select on halodb.vw_gom_custom_reports_worksheet_pivot to halo with grant option;

grant select on halodb.vw_gom_custom_reports_worksheet_pivot to interface_datamart with grant option;

grant update on halodb.vw_gom_custom_reports_worksheet_pivot to halo;

