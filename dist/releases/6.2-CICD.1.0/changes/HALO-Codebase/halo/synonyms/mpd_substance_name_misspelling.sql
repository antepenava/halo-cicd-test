-- liquibase formatted sql
-- changeset HALO:1764328998776 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_name_misspelling.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_name_misspelling.sql:null:a5f560776b42e79b15b1e6b6e718adcf9e27c4e2:create

create or replace editionable synonym halo.mpd_substance_name_misspelling for halodb.vw_mpd_substance_name_misspelling;

