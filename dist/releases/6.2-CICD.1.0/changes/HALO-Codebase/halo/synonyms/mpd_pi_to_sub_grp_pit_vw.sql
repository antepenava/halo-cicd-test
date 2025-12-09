-- liquibase formatted sql
-- changeset HALO:1764328996884 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_to_sub_grp_pit_vw.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_to_sub_grp_pit_vw.sql:null:8afb389ec14ada73147d602722a6f9d3064c800c:create

create or replace editionable synonym halo.mpd_pi_to_sub_grp_pit_vw for halodb.vw_mpd_pi_to_sub_grp_pit_vw;

