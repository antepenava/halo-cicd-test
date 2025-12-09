-- liquibase formatted sql
-- changeset HALODB:1764329219708 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_entity_id.sql:null:52271f158e05fa0f60a42df2cdb7c9acf4297aad:create

create index halodb.idx_mpd_device_entity_id on
    halodb.mpd_device (
        entity_id
    );

