-- liquibase formatted sql
-- changeset HALO:1764328995833 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_pp_phpid_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_pp_phpid_delete_log.sql:null:ee4f98b05ba6896f3d2d8ca39fc1a04b04961d8a:create

create or replace editionable synonym halo.mpd_mp_pp_phpid_delete_log for halodb.vw_mpd_mp_pp_phpid_delete_log;

