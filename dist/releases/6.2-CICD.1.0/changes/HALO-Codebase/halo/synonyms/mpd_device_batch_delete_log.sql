-- liquibase formatted sql
-- changeset HALO:1764328993544 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_device_batch_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_device_batch_delete_log.sql:null:6af6fba6a158c3cd5cdbae3393dd11022ca854ce:create

create or replace editionable synonym halo.mpd_device_batch_delete_log for halodb.vw_mpd_device_batch_delete_log;

