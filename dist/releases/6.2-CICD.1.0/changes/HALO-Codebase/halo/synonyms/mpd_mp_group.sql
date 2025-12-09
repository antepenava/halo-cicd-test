-- liquibase formatted sql
-- changeset HALO:1764328994603 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_group.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_group.sql:null:b721e09232df97b25946fb17e8f9c80797d69c2c:create

create or replace editionable synonym halo.mpd_mp_group for halodb.vw_mpd_mp_group;

