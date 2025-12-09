-- liquibase formatted sql
-- changeset HALO:1764328995231 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_name_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_name_delete_log.sql:null:11dde406cb9ba767fee2c2ced6a80a2fcab1f282:create

create or replace editionable synonym halo.mpd_mp_name_delete_log for halodb.vw_mpd_mp_name_delete_log;

