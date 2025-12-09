-- liquibase formatted sql
-- changeset HALODB:1764246574863 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_computation.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_computation.sql:null:dd3b1cf37c77e97f57d352496d6ff38362e6161e:create

grant delete on halodb.vw_gom_custom_reports_worksheet_computation to halo;

grant insert on halodb.vw_gom_custom_reports_worksheet_computation to halo;

grant select on halodb.vw_gom_custom_reports_worksheet_computation to halo with grant option;

grant select on halodb.vw_gom_custom_reports_worksheet_computation to interface_datamart with grant option;

grant update on halodb.vw_gom_custom_reports_worksheet_computation to halo;

