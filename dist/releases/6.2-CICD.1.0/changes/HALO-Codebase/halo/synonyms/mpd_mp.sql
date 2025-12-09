-- liquibase formatted sql
-- changeset HALO:1764328994328 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp.sql:null:0fa0339a376d38d927d9bc36217b9fecccdb66f7:create

create or replace editionable synonym halo.mpd_mp for halodb.vw_mpd_mp;

