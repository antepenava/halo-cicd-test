-- liquibase formatted sql
-- changeset HALODB:1764329243023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_last_modified_date.sql:null:e11c4104b9cda41fb532233b478b9deda0934f9b:create

create index halodb.idx_mpd_st_source_last_modified_date on
    halodb.mpd_st_source (
        last_modified_date
    );

