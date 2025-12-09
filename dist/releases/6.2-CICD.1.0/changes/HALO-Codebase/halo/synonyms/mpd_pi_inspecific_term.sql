-- liquibase formatted sql
-- changeset HALO:1764328996361 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_inspecific_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_inspecific_term.sql:null:e726aabed7a0d49ac4f6059af82dd2f6f8ed89f9:create

create or replace editionable synonym halo.mpd_pi_inspecific_term for halodb.vw_mpd_pi_inspecific_term;

