-- liquibase formatted sql
-- changeset HALO:1764328995965 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_pp_roa_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_pp_roa_delete_log.sql:null:fdf7b04792021d95f33806e1cd52acef4dc9c7d2:create

create or replace editionable synonym halo.mpd_mp_pp_roa_delete_log for halodb.vw_mpd_mp_pp_roa_delete_log;

