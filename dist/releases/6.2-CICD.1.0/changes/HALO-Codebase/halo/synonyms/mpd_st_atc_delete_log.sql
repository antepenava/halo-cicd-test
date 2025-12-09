-- liquibase formatted sql
-- changeset HALO:1764328997808 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_atc_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_atc_delete_log.sql:null:75454785de83a242a667f7fd14e02ddcad31dc26:create

create or replace editionable synonym halo.mpd_st_atc_delete_log for halodb.vw_mpd_st_atc_delete_log;

