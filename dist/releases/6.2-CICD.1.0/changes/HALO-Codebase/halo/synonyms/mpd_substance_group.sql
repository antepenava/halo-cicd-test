-- liquibase formatted sql
-- changeset HALO:1764328998355 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance_group.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance_group.sql:null:f8f28f8e3725b5f441da84128c2ca1f012351452:create

create or replace editionable synonym halo.mpd_substance_group for halodb.vw_mpd_substance_group;

