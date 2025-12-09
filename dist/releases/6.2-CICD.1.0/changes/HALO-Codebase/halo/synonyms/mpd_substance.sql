-- liquibase formatted sql
-- changeset HALO:1764328998223 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_substance.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_substance.sql:null:2835d294e0c423d90bd775094aaf39bd418175ac:create

create or replace editionable synonym halo.mpd_substance for halodb.vw_mpd_substance;

