-- liquibase formatted sql
-- changeset HALO:1764328997921 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_mfl_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_mfl_delete_log.sql:null:60bd1024fb49ecebc6f931a8ddb07c66ce664871:create

create or replace editionable synonym halo.mpd_st_mfl_delete_log for halodb.vw_mpd_st_mfl_delete_log;

