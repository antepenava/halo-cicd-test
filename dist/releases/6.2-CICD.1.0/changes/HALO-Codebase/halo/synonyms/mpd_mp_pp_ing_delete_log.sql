-- liquibase formatted sql
-- changeset HALO:1764328995685 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_pp_ing_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_pp_ing_delete_log.sql:null:ae1f9ea2eb44fcc34ae97e605edaca8d03a31cbd:create

create or replace editionable synonym halo.mpd_mp_pp_ing_delete_log for halodb.vw_mpd_mp_pp_ing_delete_log;

