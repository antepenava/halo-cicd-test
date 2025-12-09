-- liquibase formatted sql
-- changeset HALODB:1764246574951 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_group_by.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_group_by.sql:null:b9ee09d5e4211a31a64b9b9c307cc3fbb874f656:create

grant delete on halodb.vw_gom_custom_reports_worksheet_group_by to halo;

grant insert on halodb.vw_gom_custom_reports_worksheet_group_by to halo;

grant select on halodb.vw_gom_custom_reports_worksheet_group_by to halo with grant option;

grant select on halodb.vw_gom_custom_reports_worksheet_group_by to interface_datamart with grant option;

grant update on halodb.vw_gom_custom_reports_worksheet_group_by to halo;

