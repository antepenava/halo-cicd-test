-- liquibase formatted sql
-- changeset HALODB:1764329247608 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_last_modified_date.sql:null:b47ce61a82857aecce9602f47f2495d4bcd15ea0:create

create index halodb.idx_mpd_substance_subid_last_modified_date on
    halodb.mpd_substance_subid (
        last_modified_date
    );

