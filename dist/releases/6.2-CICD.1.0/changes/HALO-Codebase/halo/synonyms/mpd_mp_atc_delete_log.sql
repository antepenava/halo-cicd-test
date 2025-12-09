-- liquibase formatted sql
-- changeset HALO:1764328994469 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_mp_atc_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_mp_atc_delete_log.sql:null:d1504cd74e8be5860938af697c33ae3864832696:create

create or replace editionable synonym halo.mpd_mp_atc_delete_log for halodb.vw_mpd_mp_atc_delete_log;

