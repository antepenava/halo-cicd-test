-- liquibase formatted sql
-- changeset HALODB:1764246597072 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_name_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_name_delete_log.sql:null:24084c1eb53030265c194832b568346202dd201a:create

grant delete on halodb.vw_mpd_mp_name_delete_log to halo;

grant insert on halodb.vw_mpd_mp_name_delete_log to halo;

grant select on halodb.vw_mpd_mp_name_delete_log to halo with grant option;

grant select on halodb.vw_mpd_mp_name_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_name_delete_log to halo;

