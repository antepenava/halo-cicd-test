-- liquibase formatted sql
-- changeset HALODB:1764329239889 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_api_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_api_modified_date.sql:null:6fd252993d7669527487a348b8338a0d32139c71:create

create index halodb.idx_mpd_st_admin_route_api_modified_date on
    halodb.mpd_st_admin_route (
        api_modified_date
    );

