-- liquibase formatted sql
-- changeset HALODB:1764329219314 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_dev_nom_cs.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_dev_nom_cs.sql:null:7c25b61563482e077bb2673c0752f35cc5e30c19:create

create index halodb.idx_mpd_device_devid_dev_nom_cs on
    halodb.mpd_device_devid (
        mpd_device_id,
        device_nomenclature_code_system
    );

