-- liquibase formatted sql
-- changeset HALODB:1764246575067 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_pivot_sort.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_custom_reports_worksheet_pivot_sort.sql:null:d5cf829c015ddad97c7138a94dc8b8c349b464b5:create

grant delete on halodb.vw_gom_custom_reports_worksheet_pivot_sort to halo;

grant insert on halodb.vw_gom_custom_reports_worksheet_pivot_sort to halo;

grant select on halodb.vw_gom_custom_reports_worksheet_pivot_sort to halo with grant option;

grant select on halodb.vw_gom_custom_reports_worksheet_pivot_sort to interface_datamart with grant option;

grant update on halodb.vw_gom_custom_reports_worksheet_pivot_sort to halo;

