-- liquibase formatted sql
-- changeset HALO:1764328998162 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_source_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_source_delete_log.sql:null:094e184c7468620a71940b0456e3a4f66085a256:create

create or replace editionable synonym halo.mpd_st_source_delete_log for halodb.vw_mpd_st_source_delete_log;

