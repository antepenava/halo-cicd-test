-- liquibase formatted sql
-- changeset HALODB:1764329288091 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\unq_mpd_device_devid_src.sql
-- sqlcl_snapshot src/database/halodb/indexes/unq_mpd_device_devid_src.sql:null:43ea5313961986509b7868e035517174105710af:create

create unique index halodb.unq_mpd_device_devid_src on
    halodb.mpd_device_devid (
        mpd_device_id,
        mpd_st_source_id
    );

