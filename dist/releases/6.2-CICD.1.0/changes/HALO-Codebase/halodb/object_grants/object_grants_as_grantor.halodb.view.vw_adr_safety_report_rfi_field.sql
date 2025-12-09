-- liquibase formatted sql
-- changeset HALODB:1764246572876 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_adr_safety_report_rfi_field.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_adr_safety_report_rfi_field.sql:null:90a115fa52d69b7718ef6c8066edfbed19b4ecfd:create

grant delete on halodb.vw_adr_safety_report_rfi_field to halo;

grant insert on halodb.vw_adr_safety_report_rfi_field to halo;

grant select on halodb.vw_adr_safety_report_rfi_field to halo with grant option;

grant select on halodb.vw_adr_safety_report_rfi_field to interface_datamart with grant option;

grant update on halodb.vw_adr_safety_report_rfi_field to halo;

