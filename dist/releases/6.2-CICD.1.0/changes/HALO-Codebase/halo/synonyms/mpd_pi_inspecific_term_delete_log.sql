-- liquibase formatted sql
-- changeset HALO:1764328996424 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_inspecific_term_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_inspecific_term_delete_log.sql:null:0a42149e5bde22fe671f206b6b395ab49e7c248a:create

create or replace editionable synonym halo.mpd_pi_inspecific_term_delete_log for halodb.vw_mpd_pi_inspecific_term_delete_log;

