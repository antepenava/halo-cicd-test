-- liquibase formatted sql
-- changeset HALODB:1764329241321 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_mfl_api_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_mfl_api_modified_date.sql:null:d9f367372c12fe810b76372ceeaf8879c0165318:create

create index halodb.idx_mpd_st_mfl_api_modified_date on
    halodb.mpd_st_mfl (
        api_modified_date
    );

