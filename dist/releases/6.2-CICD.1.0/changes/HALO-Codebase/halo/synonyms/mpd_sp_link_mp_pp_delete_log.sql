-- liquibase formatted sql
-- changeset HALO:1764328997460 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sp_link_mp_pp_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sp_link_mp_pp_delete_log.sql:null:ca19bf5f2770d3e6ff4c91290c1c647010229ea0:create

create or replace editionable synonym halo.mpd_sp_link_mp_pp_delete_log for halodb.vw_mpd_sp_link_mp_pp_delete_log;

