-- liquibase formatted sql
-- changeset HALO:1764328995322 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_package.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_package.sql:null:0605686d7518ca167c857f681c23ecbf9b5efe24:create

create or replace editionable synonym halo.mpd_mp_package for halodb.vw_mpd_mp_package;

