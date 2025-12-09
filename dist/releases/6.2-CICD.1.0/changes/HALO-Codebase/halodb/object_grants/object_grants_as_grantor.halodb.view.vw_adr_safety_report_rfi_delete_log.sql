-- liquibase formatted sql
-- changeset HALODB:1764246572841 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_adr_safety_report_rfi_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_adr_safety_report_rfi_delete_log.sql:null:5fc36ef3c4ea81d2e7361592b7c45c332333983f:create

grant delete on halodb.vw_adr_safety_report_rfi_delete_log to halo;

grant insert on halodb.vw_adr_safety_report_rfi_delete_log to halo;

grant select on halodb.vw_adr_safety_report_rfi_delete_log to halo with grant option;

grant select on halodb.vw_adr_safety_report_rfi_delete_log to interface_datamart with grant option;

grant update on halodb.vw_adr_safety_report_rfi_delete_log to halo;

