-- liquibase formatted sql
-- changeset HALODB:1764246572735 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_adr_safety_report_field.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_adr_safety_report_field.sql:null:fb3050b705966b4df278c93f81b143545e342842:create

grant delete on halodb.vw_adr_safety_report_field to halo;

grant insert on halodb.vw_adr_safety_report_field to halo;

grant select on halodb.vw_adr_safety_report_field to halo with grant option;

grant select on halodb.vw_adr_safety_report_field to interface_datamart with grant option;

grant update on halodb.vw_adr_safety_report_field to halo;

