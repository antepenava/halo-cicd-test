-- liquibase formatted sql
-- changeset HALO:1764328995091 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_mpid_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_mpid_delete_log.sql:null:ac6978209d8eec13b59b87e2d21ac39cd5b8a2cf:create

create or replace editionable synonym halo.mpd_mp_mpid_delete_log for halodb.vw_mpd_mp_mpid_delete_log;

