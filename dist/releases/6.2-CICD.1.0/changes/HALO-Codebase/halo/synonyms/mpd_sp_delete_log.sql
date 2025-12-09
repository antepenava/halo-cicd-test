-- liquibase formatted sql
-- changeset HALO:1764328997246 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sp_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sp_delete_log.sql:null:43bbdb01d96ed30e9af9d41e4e6faf1208833d97:create

create or replace editionable synonym halo.mpd_sp_delete_log for halodb.vw_mpd_sp_delete_log;

