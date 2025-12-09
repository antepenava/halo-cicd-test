-- liquibase formatted sql
-- changeset HALODB:1764246595260 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_psr.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_psr.sql:null:fb366e49e87cb0184919d30b7de57b4537d94345:create

grant delete on halodb.vw_mir_psr to halo;

grant insert on halodb.vw_mir_psr to halo;

grant select on halodb.vw_mir_psr to halo with grant option;

grant select on halodb.vw_mir_psr to interface_datamart with grant option;

grant update on halodb.vw_mir_psr to halo;

