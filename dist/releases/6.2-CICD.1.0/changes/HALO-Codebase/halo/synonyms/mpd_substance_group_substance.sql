-- liquibase formatted sql
-- changeset HALO:1764328998482 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_group_substance.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_group_substance.sql:null:1983a485dfa7155ee10578175f8142a586b7349e:create

create or replace editionable synonym halo.mpd_substance_group_substance for halodb.vw_mpd_substance_group_substance;

