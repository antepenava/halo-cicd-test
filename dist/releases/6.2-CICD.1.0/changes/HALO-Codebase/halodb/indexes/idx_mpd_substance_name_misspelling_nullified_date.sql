-- liquibase formatted sql
-- changeset HALODB:1764329246393 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_nullified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_nullified_date.sql:null:0061eed93600c6f5419178fda2cdb4a0ccf60156:create

create index halodb.idx_mpd_substance_name_misspelling_nullified_date on
    halodb.mpd_substance_name_misspelling (
        nullified_date
    );

