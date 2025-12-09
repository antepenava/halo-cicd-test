-- liquibase formatted sql
-- changeset HALODB:1764246575028 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_pivot_agg.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_pivot_agg.sql:null:c25917b424d6b1c91d3ae82e02328ae108535e59:create

grant delete on halodb.vw_gom_custom_reports_worksheet_pivot_agg to halo;

grant insert on halodb.vw_gom_custom_reports_worksheet_pivot_agg to halo;

grant select on halodb.vw_gom_custom_reports_worksheet_pivot_agg to halo with grant option;

grant select on halodb.vw_gom_custom_reports_worksheet_pivot_agg to interface_datamart with grant option;

grant update on halodb.vw_gom_custom_reports_worksheet_pivot_agg to halo;

