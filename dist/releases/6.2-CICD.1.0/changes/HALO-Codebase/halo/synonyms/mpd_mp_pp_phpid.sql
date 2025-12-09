-- liquibase formatted sql
-- changeset HALO:1764328995757 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_pp_phpid.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_pp_phpid.sql:null:d0301f22ed91b087b2056fa0d333b560e51ef7a8:create

create or replace editionable synonym halo.mpd_mp_pp_phpid for halodb.vw_mpd_mp_pp_phpid;

