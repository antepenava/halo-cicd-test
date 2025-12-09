-- liquibase formatted sql
-- changeset HALO:1764328997516 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sp_link_pi.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sp_link_pi.sql:null:595675264874b837cd07e3ae1875db8c7d17d201:create

create or replace editionable synonym halo.mpd_sp_link_pi for halodb.vw_mpd_sp_link_pi;

