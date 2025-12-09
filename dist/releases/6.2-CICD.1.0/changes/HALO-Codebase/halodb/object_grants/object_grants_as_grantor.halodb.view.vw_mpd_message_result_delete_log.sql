-- liquibase formatted sql
-- changeset HALODB:1764246596497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_message_result_delete_log.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_message_result_delete_log.sql:null:c9e25df7dabe13c43061248a12bcd0c954ef4406:create

grant delete on halodb.vw_mpd_message_result_delete_log to halo;

grant insert on halodb.vw_mpd_message_result_delete_log to halo;

grant select on halodb.vw_mpd_message_result_delete_log to halo with grant option;

grant select on halodb.vw_mpd_message_result_delete_log to interface_datamart with grant option;

grant update on halodb.vw_mpd_message_result_delete_log to halo;

