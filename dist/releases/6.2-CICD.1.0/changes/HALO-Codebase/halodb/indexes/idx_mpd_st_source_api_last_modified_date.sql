-- liquibase formatted sql
-- changeset HALODB:1764329242455 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_api_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_api_last_modified_date.sql:null:5b2115a255899a7c5dbc76a8b7fb9ad4d4942b28:create

create index halodb.idx_mpd_st_source_api_last_modified_date on
    halodb.mpd_st_source (
        api_last_modified_date
    );

