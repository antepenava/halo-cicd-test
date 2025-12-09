-- liquibase formatted sql
-- changeset HALO:1764328993418 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_device_batch.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_device_batch.sql:null:60b19fafe522e2a1f3445153d7880f5f5d16362c:create

create or replace editionable synonym halo.mpd_device_batch for halodb.vw_mpd_device_batch;

