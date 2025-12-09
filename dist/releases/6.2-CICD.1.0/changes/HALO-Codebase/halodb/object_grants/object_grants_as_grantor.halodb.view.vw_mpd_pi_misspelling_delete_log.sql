-- liquibase formatted sql
-- changeset HALODB:1764246598006 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_pi_misspelling_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_pi_misspelling_delete_log.sql:null:9634929c8457ca7a74cf29693bc11f98ac28b832:create

grant delete on halodb.vw_mpd_pi_misspelling_delete_log to halo;

grant insert on halodb.vw_mpd_pi_misspelling_delete_log to halo;

grant select on halodb.vw_mpd_pi_misspelling_delete_log to halo with grant option;

grant select on halodb.vw_mpd_pi_misspelling_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_pi_misspelling_delete_log to halo;

