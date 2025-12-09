-- liquibase formatted sql
-- changeset HALODB:1764246596457 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_message_result.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_message_result.sql:null:52218ddf5eeafa3f4df42788490dab8ee7b9f2e7:create

grant delete on halodb.vw_mpd_message_result to halo;

grant insert on halodb.vw_mpd_message_result to halo;

grant select on halodb.vw_mpd_message_result to halo with grant option;

grant select on halodb.vw_mpd_message_result to interface_datamart with grant option;

grant update on halodb.vw_mpd_message_result to halo;

