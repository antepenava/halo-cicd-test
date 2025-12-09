-- liquibase formatted sql
-- changeset HALODB:1764329219440 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_entity_id.sql:null:74a1e89bab8298b5d003d7db59fb0b899ad4ba4d:create

create index halodb.idx_mpd_device_devid_entity_id on
    halodb.mpd_device_devid (
        entity_id
    );

