-- liquibase formatted sql
-- changeset HALO:1764328994256 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_message_result_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_message_result_delete_log.sql:null:93d88f6109a56bd9acaa17173ad29b2d71f80fe3:create

create or replace editionable synonym halo.mpd_message_result_delete_log for halodb.vw_mpd_message_result_delete_log;

