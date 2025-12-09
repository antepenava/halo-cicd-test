-- liquibase formatted sql
-- changeset HALO:1764328994949 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_license_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_license_delete_log.sql:null:f5f3e909e0a541e8206899c1a93bc36cee080c4a:create

create or replace editionable synonym halo.mpd_mp_license_delete_log for halodb.vw_mpd_mp_license_delete_log;

