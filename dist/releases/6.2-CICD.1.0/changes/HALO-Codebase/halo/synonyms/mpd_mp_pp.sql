-- liquibase formatted sql
-- changeset HALO:1764328995471 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_pp.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_pp.sql:null:66232815c746fc80eaad30ae1483c554e95c929b:create

create or replace editionable synonym halo.mpd_mp_pp for halodb.vw_mpd_mp_pp;

