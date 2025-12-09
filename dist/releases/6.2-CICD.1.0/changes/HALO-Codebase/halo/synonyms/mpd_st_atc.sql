-- liquibase formatted sql
-- changeset HALO:1764328997750 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_st_atc.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_st_atc.sql:null:8cb9bc9160b1924ce0e2a924b75c6e82d17b21b7:create

create or replace editionable synonym halo.mpd_st_atc for halodb.vw_mpd_st_atc;

