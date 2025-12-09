-- liquibase formatted sql
-- changeset HALODB:1764246597705 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_combinations_gc.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_combinations_gc.sql:null:6a5ecd3f37a2fb31172feb0f6091da46a38d48fb:create

grant delete on halodb.vw_mpd_pi_combinations_gc to halo;

grant insert on halodb.vw_mpd_pi_combinations_gc to halo;

grant select on halodb.vw_mpd_pi_combinations_gc to halo with grant option;

grant select on halodb.vw_mpd_pi_combinations_gc to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_combinations_gc to halo;

