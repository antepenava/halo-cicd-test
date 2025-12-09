-- liquibase formatted sql
-- changeset HALODB:1764329220255 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_trademark.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_trademark.sql:null:6fbb5ea0af5e7a215a450af538b09a7cbf79834f:create

create index halodb.idx_mpd_device_trademark on
    halodb.mpd_device (
        trademark_name
    );

