-- liquibase formatted sql
-- changeset HALODB:1764246574820 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_gom_custom_report_analysis.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_gom_custom_report_analysis.sql:null:da2d9adc5c7ec24b90dc46ec911fd4f20da827d2:create

grant delete on halodb.vw_gom_custom_report_analysis to halo;

grant insert on halodb.vw_gom_custom_report_analysis to halo;

grant select on halodb.vw_gom_custom_report_analysis to halo with grant option;

grant select on halodb.vw_gom_custom_report_analysis to interface_datamart with grant option;

grant update on halodb.vw_gom_custom_report_analysis to halo;

