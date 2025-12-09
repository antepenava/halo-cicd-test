-- liquibase formatted sql
-- changeset HALO:1764328993765 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mpd_device_devid.sql
-- sqlcl_snapshot src/database/halo/synonyms/mpd_device_devid.sql:null:63e9e75822b34379555c621291301a56bd179f6d:create

create or replace editionable synonym halo.mpd_device_devid for halodb.vw_mpd_device_devid;

