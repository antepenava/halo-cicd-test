-- liquibase formatted sql
-- changeset HALODB:1764246588460 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_reporter_type.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_reporter_type.sql:null:7fa1b8d348e3a5135509c94b4d921342eaa3fe23:create

grant delete on halodb.vw_lk_mir_reporter_type to halo;

grant insert on halodb.vw_lk_mir_reporter_type to halo;

grant select on halodb.vw_lk_mir_reporter_type to halo with grant option;

grant select on halodb.vw_lk_mir_reporter_type to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_reporter_type to halo;

