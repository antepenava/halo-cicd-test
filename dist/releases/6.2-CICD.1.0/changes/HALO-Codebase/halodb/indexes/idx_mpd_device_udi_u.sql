-- liquibase formatted sql
-- changeset HALODB:1764329220487 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_udi_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_udi_u.sql:null:0ed3be477b68ed2532a2cf03731d5282c29f5705:create

create index halodb.idx_mpd_device_udi_u on
    halodb.mpd_device ( upper(udi) );

