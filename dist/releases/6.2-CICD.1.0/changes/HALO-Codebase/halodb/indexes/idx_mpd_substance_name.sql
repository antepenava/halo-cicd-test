-- liquibase formatted sql
-- changeset HALODB:1764329245353 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name.sql:null:f3cc5e565c2d1745db14d0af23d59f4d31b09826:create

create index halodb.idx_mpd_substance_name on
    halodb.mpd_substance_name (
        substance_name
    );

