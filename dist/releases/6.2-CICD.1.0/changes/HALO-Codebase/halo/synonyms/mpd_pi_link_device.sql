-- liquibase formatted sql
-- changeset HALO:1764328996486 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_link_device.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_link_device.sql:null:f2e045e9c687f39b9d2f00c036ffb65c3f137ad1:create

create or replace editionable synonym halo.mpd_pi_link_device for halodb.vw_mpd_pi_link_device;

