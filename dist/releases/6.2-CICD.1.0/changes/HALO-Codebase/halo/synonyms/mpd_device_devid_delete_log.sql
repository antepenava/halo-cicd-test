-- liquibase formatted sql
-- changeset HALO:1764328993853 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_device_devid_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_device_devid_delete_log.sql:null:094f8e81bda34f7f4831589fd632d1a87a3f05e2:create

create or replace editionable synonym halo.mpd_device_devid_delete_log for halodb.vw_mpd_device_devid_delete_log;

