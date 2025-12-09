-- liquibase formatted sql
-- changeset HALO:1764328994750 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_ind.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_ind.sql:null:b5d9b4ac0b86b19044decbebfc05817fd3778029:create

create or replace editionable synonym halo.mpd_mp_ind for halodb.vw_mpd_mp_ind;

