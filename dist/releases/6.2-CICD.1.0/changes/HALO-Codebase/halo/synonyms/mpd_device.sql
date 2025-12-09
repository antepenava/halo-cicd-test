-- liquibase formatted sql
-- changeset HALO:1764328993335 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_device.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_device.sql:null:1f4349f16a760f7c84c58217ddea5de64aad92f5:create

create or replace editionable synonym halo.mpd_device for halodb.vw_mpd_device;

