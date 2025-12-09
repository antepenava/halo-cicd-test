-- liquibase formatted sql
-- changeset HALODB:1764329241273 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_mfl_api_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_mfl_api_last_modified_date.sql:null:226e6ea7e6991ad12375144eb010e0a61ea52115:create

create index halodb.idx_mpd_st_mfl_api_last_modified_date on
    halodb.mpd_st_mfl (
        api_last_modified_date
    );

