-- liquibase formatted sql
-- changeset HALODB:1764329245141 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_last_modified_date.sql:null:6b6bd7ae55d5b98cee10c4e7855eaffbfef85a7d:create

create index halodb.idx_mpd_substance_last_modified_date on
    halodb.mpd_substance (
        last_modified_date
    );

