-- liquibase formatted sql
-- changeset HALODB:1764246596633 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_mp_atc_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_mp_atc_delete_log.sql:null:d38ec6e39c7101effa9d64893229f1ec1df0ce81:create

grant delete on halodb.vw_mpd_mp_atc_delete_log to halo;

grant insert on halodb.vw_mpd_mp_atc_delete_log to halo;

grant select on halodb.vw_mpd_mp_atc_delete_log to halo with grant option;

grant select on halodb.vw_mpd_mp_atc_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_mp_atc_delete_log to halo;

