-- liquibase formatted sql
-- changeset HALODB:1764246596414 stripComments:false  logicalFilePath:HALO-Codebase\halodb\object_grants\object_grants_as_grantor.halodb.view.vw_mpd_message_detail.sql
-- sqlcl_snapshot src/database/halodb/object_grants/object_grants_as_grantor.halodb.view.vw_mpd_message_detail.sql:null:b9ce112dd8b1b2eedb39145b3313662519d48ce5:create

grant delete on halodb.vw_mpd_message_detail to halo;

grant insert on halodb.vw_mpd_message_detail to halo;

grant select on halodb.vw_mpd_message_detail to halo with grant option;

grant select on halodb.vw_mpd_message_detail to interface_datamart with grant option;

grant update on halodb.vw_mpd_message_detail to halo;

