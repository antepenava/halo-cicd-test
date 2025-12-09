-- liquibase formatted sql
-- changeset HALODB:1764329219641 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_value.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_value.sql:null:3a9fb8f314a18efa6af6fd34f0db9467ad000f78:create

create index halodb.idx_mpd_device_devid_value on
    halodb.mpd_device_devid (
        device_nomenclature_value
    );

