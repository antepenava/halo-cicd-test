-- liquibase formatted sql
-- changeset HALO:1764328994817 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_ind_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_ind_delete_log.sql:null:1b82ab491f50e7192710a37f14d696982eff6501:create

create or replace editionable synonym halo.mpd_mp_ind_delete_log for halodb.vw_mpd_mp_ind_delete_log;

