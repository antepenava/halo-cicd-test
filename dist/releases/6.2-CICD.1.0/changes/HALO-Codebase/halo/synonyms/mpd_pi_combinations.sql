-- liquibase formatted sql
-- changeset HALO:1764328996237 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_combinations.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_combinations.sql:null:7d6da32956580019cc0e9dcf886895b218a7eaf5:create

create or replace editionable synonym halo.mpd_pi_combinations for halodb.vw_mpd_pi_combinations;

