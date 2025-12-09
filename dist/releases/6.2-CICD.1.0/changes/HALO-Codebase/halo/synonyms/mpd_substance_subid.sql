-- liquibase formatted sql
-- changeset HALO:1764328998920 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_subid.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_subid.sql:null:a0e4cbb95ffe5932a4f640db0a25e3d51dd8bbc1:create

create or replace editionable synonym halo.mpd_substance_subid for halodb.vw_mpd_substance_subid;

