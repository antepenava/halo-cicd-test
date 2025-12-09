-- liquibase formatted sql
-- changeset HALO:1764328996168 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi.sql:null:18900b2ab80374802cef8020b4ae09b0c7fea86b:create

create or replace editionable synonym halo.mpd_pi for halodb.vw_mpd_pi;

