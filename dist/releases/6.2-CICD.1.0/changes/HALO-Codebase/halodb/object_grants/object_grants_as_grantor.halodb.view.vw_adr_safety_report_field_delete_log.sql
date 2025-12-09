-- liquibase formatted sql
-- changeset HALODB:1764246572768 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_adr_safety_report_field_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_adr_safety_report_field_delete_log.sql:null:fbb95d35c4de24f70d4fd8597b3e5e2dd42c5fc6:create

grant delete on halodb.vw_adr_safety_report_field_delete_log to halo;

grant insert on halodb.vw_adr_safety_report_field_delete_log to halo;

grant select on halodb.vw_adr_safety_report_field_delete_log to halo with grant option;

grant select on halodb.vw_adr_safety_report_field_delete_log to interface_datamart with grant option;

grant update on halodb.vw_adr_safety_report_field_delete_log to halo;

