-- liquibase formatted sql
-- changeset HALO:1764328997407 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_sp_link_mp_pp.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_sp_link_mp_pp.sql:null:d9d7a92c30c063ba5cadf1b589f3dd1d401c57ea:create

create or replace editionable synonym halo.mpd_sp_link_mp_pp for halodb.vw_mpd_sp_link_mp_pp;

