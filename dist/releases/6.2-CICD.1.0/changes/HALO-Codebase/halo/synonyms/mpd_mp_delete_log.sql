-- liquibase formatted sql
-- changeset HALO:1764328994541 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_delete_log.sql:null:3b1c50bf16a53b5c0853aae395e2f9d118ffe7c6:create

create or replace editionable synonym halo.mpd_mp_delete_log for halodb.vw_mpd_mp_delete_log;

