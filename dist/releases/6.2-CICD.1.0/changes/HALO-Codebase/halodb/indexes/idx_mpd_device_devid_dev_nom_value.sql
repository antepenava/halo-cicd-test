-- liquibase formatted sql
-- changeset HALODB:1764329219379 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_dev_nom_value.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_dev_nom_value.sql:null:1a1fb51fc667b86dc49162f85c345149ffdb7d1d:create

create index halodb.idx_mpd_device_devid_dev_nom_value on
    halodb.mpd_device_devid (
        mpd_device_id,
        device_nomenclature_value
    );

