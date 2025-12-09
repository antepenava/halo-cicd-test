-- liquibase formatted sql
-- changeset HALO:1764328994678 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_group_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_group_delete_log.sql:null:3d1dc0eeb6db43879502e8bf211319b6fad7f7a5:create

create or replace editionable synonym halo.mpd_mp_group_delete_log for halodb.vw_mpd_mp_group_delete_log;

