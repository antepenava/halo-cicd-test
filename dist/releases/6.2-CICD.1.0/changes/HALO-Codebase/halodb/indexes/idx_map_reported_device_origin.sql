-- liquibase formatted sql
-- changeset HALODB:1764329171983 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_device_origin.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_device_origin.sql:null:841206297f564689e704da3b1892442ab9c0c8a8:create

create index halodb.idx_map_reported_device_origin on
    halodb.map_reported_device (
        origin
    );

