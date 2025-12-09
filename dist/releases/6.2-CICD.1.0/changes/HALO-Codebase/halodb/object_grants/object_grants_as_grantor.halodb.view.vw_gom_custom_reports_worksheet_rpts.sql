-- liquibase formatted sql
-- changeset HALODB:1764246575103 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_rpts.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_rpts.sql:null:0b4b47aefc8cce2b5b5a5925bc726a1b333b1e70:create

grant delete on halodb.vw_gom_custom_reports_worksheet_rpts to halo;

grant insert on halodb.vw_gom_custom_reports_worksheet_rpts to halo;

grant select on halodb.vw_gom_custom_reports_worksheet_rpts to halo with grant option;

grant select on halodb.vw_gom_custom_reports_worksheet_rpts to interface_datamart with grant option;

grant update on halodb.vw_gom_custom_reports_worksheet_rpts to halo;

