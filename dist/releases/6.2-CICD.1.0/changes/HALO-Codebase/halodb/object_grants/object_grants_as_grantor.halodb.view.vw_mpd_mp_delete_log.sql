-- liquibase formatted sql
-- changeset HALODB:1764246596670 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_delete_log.sql:null:f1738ee7cb3cfee71b88ab5b0cb25a3cebd0daef:create

grant delete on halodb.vw_mpd_mp_delete_log to halo;

grant insert on halodb.vw_mpd_mp_delete_log to halo;

grant select on halodb.vw_mpd_mp_delete_log to halo with grant option;

grant select on halodb.vw_mpd_mp_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_delete_log to halo;

