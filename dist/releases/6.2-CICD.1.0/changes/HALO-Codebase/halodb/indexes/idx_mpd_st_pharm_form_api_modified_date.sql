-- liquibase formatted sql
-- changeset HALODB:1764329241786 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_api_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_api_modified_date.sql:null:1d0d54c04a42032a9106ac404eab30c96bd3bab4:create

create index halodb.idx_mpd_st_pharm_form_api_modified_date on
    halodb.mpd_st_pharm_form (
        api_modified_date
    );

