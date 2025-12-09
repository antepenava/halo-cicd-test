-- liquibase formatted sql
-- changeset HALO:1764328995552 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_pp_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_pp_delete_log.sql:null:c10ad7418db4c8d8d5ce9853a8bc961cac8a8913:create

create or replace editionable synonym halo.mpd_mp_pp_delete_log for halodb.vw_mpd_mp_pp_delete_log;

