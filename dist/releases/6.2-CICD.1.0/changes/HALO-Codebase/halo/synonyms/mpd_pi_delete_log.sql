-- liquibase formatted sql
-- changeset HALO:1764328996299 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_delete_log.sql:null:6dad20f8008b3de5be554b2d285460d2cecdf372:create

create or replace editionable synonym halo.mpd_pi_delete_log for halodb.vw_mpd_pi_delete_log;

