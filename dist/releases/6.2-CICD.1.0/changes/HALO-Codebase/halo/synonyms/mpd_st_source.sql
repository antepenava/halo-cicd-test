-- liquibase formatted sql
-- changeset HALO:1764328998105 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_source.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_source.sql:null:67e7e24b7d45ccaeb19297f398e8dd172c8bc61b:create

create or replace editionable synonym halo.mpd_st_source for halodb.vw_mpd_st_source;

