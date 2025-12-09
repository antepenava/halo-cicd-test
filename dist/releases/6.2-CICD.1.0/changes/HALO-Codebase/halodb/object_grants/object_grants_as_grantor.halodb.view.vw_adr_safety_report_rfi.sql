-- liquibase formatted sql
-- changeset HALODB:1764246572806 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_adr_safety_report_rfi.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_adr_safety_report_rfi.sql:null:101740e95aa6887f718fbfbfbb04acfe0f799b57:create

grant delete on halodb.vw_adr_safety_report_rfi to halo;

grant insert on halodb.vw_adr_safety_report_rfi to halo;

grant select on halodb.vw_adr_safety_report_rfi to halo with grant option;

grant select on halodb.vw_adr_safety_report_rfi to interface_datamart with grant option;

grant update on halodb.vw_adr_safety_report_rfi to halo;

