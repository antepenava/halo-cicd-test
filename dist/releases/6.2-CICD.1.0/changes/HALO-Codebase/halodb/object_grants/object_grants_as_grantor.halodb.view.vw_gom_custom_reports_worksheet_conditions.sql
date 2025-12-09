-- liquibase formatted sql
-- changeset HALODB:1764246574906 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_conditions.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_conditions.sql:null:07f8330ef561cf2ad02075adb4e54936266eb576:create

grant delete on halodb.vw_gom_custom_reports_worksheet_conditions to halo;

grant insert on halodb.vw_gom_custom_reports_worksheet_conditions to halo;

grant select on halodb.vw_gom_custom_reports_worksheet_conditions to halo with grant option;

grant select on halodb.vw_gom_custom_reports_worksheet_conditions to interface_datamart with grant option;

grant update on halodb.vw_gom_custom_reports_worksheet_conditions to halo;

