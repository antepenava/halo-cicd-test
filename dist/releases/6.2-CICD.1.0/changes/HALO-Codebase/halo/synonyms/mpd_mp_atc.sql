-- liquibase formatted sql
-- changeset HALO:1764328994394 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_atc.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_atc.sql:null:b4362ae60b40e613c0deb8c262e3a1273b5f898f:create

create or replace editionable synonym halo.mpd_mp_atc for halodb.vw_mpd_mp_atc;

