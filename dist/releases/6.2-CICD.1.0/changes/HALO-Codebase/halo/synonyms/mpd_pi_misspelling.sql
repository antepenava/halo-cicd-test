-- liquibase formatted sql
-- changeset HALO:1764328996756 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_misspelling.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_misspelling.sql:null:e1d33bb34d893966d26c8108ab432db9286bdbc3:create

create or replace editionable synonym halo.mpd_pi_misspelling for halodb.vw_mpd_pi_misspelling;

