-- liquibase formatted sql
-- changeset HALODB:1764329220184 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_slc.sql:null:42ec90042f36dc641b663521a4e13e73d69feb85:create

create index halodb.idx_mpd_device_slc on
    halodb.mpd_device (
        sender_local_code
    );

