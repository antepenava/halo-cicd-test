-- liquibase formatted sql
-- changeset HALODB:1764246588583 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_status_reporter.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_status_reporter.sql:null:2d60595e189c5a482045fbf15c078d80a922112a:create

grant delete on halodb.vw_lk_mir_status_reporter to halo;

grant insert on halodb.vw_lk_mir_status_reporter to halo;

grant select on halodb.vw_lk_mir_status_reporter to halo with grant option;

grant select on halodb.vw_lk_mir_status_reporter to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_status_reporter to halo;

