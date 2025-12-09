-- liquibase formatted sql
-- changeset HALO:1764328995155 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_name.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_name.sql:null:3bfa6d03b883c44be3d4d61776691937d2cf7bd7:create

create or replace editionable synonym halo.mpd_mp_name for halodb.vw_mpd_mp_name;

