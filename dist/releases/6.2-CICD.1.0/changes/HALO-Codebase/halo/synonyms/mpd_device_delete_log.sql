-- liquibase formatted sql
-- changeset HALO:1764328993661 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_device_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_device_delete_log.sql:null:8637b357efbcbc224fb848ab1b7f055cb27f0415:create

create or replace editionable synonym halo.mpd_device_delete_log for halodb.vw_mpd_device_delete_log;

