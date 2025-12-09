-- liquibase formatted sql
-- changeset HALO:1764328998631 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_name.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_name.sql:null:c8f669cc735d7f67a7c44f432206229a90377f04:create

create or replace editionable synonym halo.mpd_substance_name for halodb.vw_mpd_substance_name;

