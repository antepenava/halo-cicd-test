-- liquibase formatted sql
-- changeset HALO:1764328996550 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_pi_link_device_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_pi_link_device_delete_log.sql:null:72b1cb41bb7e54578c2afffb610361ed671f7842:create

create or replace editionable synonym halo.mpd_pi_link_device_delete_log for halodb.vw_mpd_pi_link_device_delete_log;

