-- liquibase formatted sql
-- changeset HALODB:1764329242521 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_api_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_api_modified_date.sql:null:164906c83e1d450fb7b3dbba4e6a814e3fe109a9:create

create index halodb.idx_mpd_st_source_api_modified_date on
    halodb.mpd_st_source (
        api_modified_date
    );

