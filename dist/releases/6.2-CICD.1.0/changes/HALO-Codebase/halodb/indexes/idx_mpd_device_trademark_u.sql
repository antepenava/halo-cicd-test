-- liquibase formatted sql
-- changeset HALODB:1764329220348 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_trademark_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_trademark_u.sql:null:7be89280fd3e5c492731520b2dfb86b3eae8fb8a:create

create index halodb.idx_mpd_device_trademark_u on
    halodb.mpd_device ( upper(trademark_name) );

