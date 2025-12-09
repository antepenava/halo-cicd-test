-- liquibase formatted sql
-- changeset HALODB:1764329092372 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mpd_device_master_rev.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mpd_device_master_rev.sql:null:54e357926301d46130c95d6af05b82f08025924a:create

create unique index halodb.ak_mpd_device_master_rev on
    halodb.mpd_device (
        master_id,
        revision,
        entity_id
    );

