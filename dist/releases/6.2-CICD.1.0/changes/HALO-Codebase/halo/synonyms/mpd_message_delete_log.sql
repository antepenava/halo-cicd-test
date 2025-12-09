-- liquibase formatted sql
-- changeset HALO:1764328994103 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_message_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_message_delete_log.sql:null:51d8459b3da127f0215adb11e1ddfd2e47b373ee:create

create or replace editionable synonym halo.mpd_message_delete_log for halodb.vw_mpd_message_delete_log;

