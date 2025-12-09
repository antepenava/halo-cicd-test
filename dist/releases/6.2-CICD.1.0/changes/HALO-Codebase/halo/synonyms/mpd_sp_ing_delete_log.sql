-- liquibase formatted sql
-- changeset HALO:1764328997361 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sp_ing_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sp_ing_delete_log.sql:null:76b9856da773f86e1be5e3954df400532e5fbe71:create

create or replace editionable synonym halo.mpd_sp_ing_delete_log for halodb.vw_mpd_sp_ing_delete_log;

