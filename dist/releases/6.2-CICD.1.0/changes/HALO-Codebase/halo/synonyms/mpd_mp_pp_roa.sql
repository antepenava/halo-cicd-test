-- liquibase formatted sql
-- changeset HALO:1764328995903 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_pp_roa.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_pp_roa.sql:null:adbf37cff8ea7631ed80914939abc7847a60e97b:create

create or replace editionable synonym halo.mpd_mp_pp_roa for halodb.vw_mpd_mp_pp_roa;

