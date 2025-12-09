-- liquibase formatted sql
-- changeset HALODB:1764246587570 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_adr_report_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_adr_report_type.sql:null:e6c39f8e2ede254ceb2f60db76cef2e60ad03b42:create

grant delete on halodb.vw_lk_adr_report_type to halo;

grant insert on halodb.vw_lk_adr_report_type to halo;

grant select on halodb.vw_lk_adr_report_type to halo with grant option;

grant select on halodb.vw_lk_adr_report_type to interface_datamart with grant option;

grant update on halodb.vw_lk_adr_report_type to halo;

