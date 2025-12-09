-- liquibase formatted sql
-- changeset HALODB:1764246588109 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_lk_mir_initial_reporter_role.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_lk_mir_initial_reporter_role.sql:null:f66f60d51506b2e6881454d7787debe231c57b24:create

grant delete on halodb.vw_lk_mir_initial_reporter_role to halo;

grant insert on halodb.vw_lk_mir_initial_reporter_role to halo;

grant select on halodb.vw_lk_mir_initial_reporter_role to halo with grant option;

grant select on halodb.vw_lk_mir_initial_reporter_role to interface_datamart with grant option;

grant update on halodb.vw_lk_mir_initial_reporter_role to halo;

