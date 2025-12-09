-- liquibase formatted sql
-- changeset HALODB:1764329220419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_udi.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_udi.sql:null:a3940a047456305db46611cdad6bf3172910c198:create

create index halodb.idx_mpd_device_udi on
    halodb.mpd_device (
        udi
    );

