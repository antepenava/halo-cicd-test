-- liquibase formatted sql
-- changeset HALO:1764328994886 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_license.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_license.sql:null:d67a9688bffb96e7b4c3c71c320730c2d99d9d68:create

create or replace editionable synonym halo.mpd_mp_license for halodb.vw_mpd_mp_license;

