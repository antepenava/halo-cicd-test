-- liquibase formatted sql
-- changeset HALO:1764328997863 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_mfl.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_mfl.sql:null:79616d03e63202033ffa2aee78b55f792d4e5cd6:create

create or replace editionable synonym halo.mpd_st_mfl for halodb.vw_mpd_st_mfl;

