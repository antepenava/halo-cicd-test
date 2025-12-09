-- liquibase formatted sql
-- changeset HALODB:1764246588417 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_report_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_report_type.sql:null:a40ee5a7eeb8f9266607654c9bd8c9c140259a52:create

grant delete on halodb.vw_lk_mir_report_type to halo;

grant insert on halodb.vw_lk_mir_report_type to halo;

grant select on halodb.vw_lk_mir_report_type to halo with grant option;

grant select on halodb.vw_lk_mir_report_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_report_type to halo;

