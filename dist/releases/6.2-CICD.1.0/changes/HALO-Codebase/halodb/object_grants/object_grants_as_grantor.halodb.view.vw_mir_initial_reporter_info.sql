-- liquibase formatted sql
-- changeset HALODB:1764246594415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mir_initial_reporter_info.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mir_initial_reporter_info.sql:null:274a9156a55fe865c3d184bbe3275eb9d5446743:create

grant delete on halodb.vw_mir_initial_reporter_info to halo;

grant insert on halodb.vw_mir_initial_reporter_info to halo;

grant select on halodb.vw_mir_initial_reporter_info to halo with grant option;

grant select on halodb.vw_mir_initial_reporter_info to interface_datamart with grant option;

grant update on halodb.vw_mir_initial_reporter_info to halo;

