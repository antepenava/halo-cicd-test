-- liquibase formatted sql
-- changeset HALODB:1764329239824 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_api_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_api_last_modified_date.sql:null:f8727c768daf9b403d9363f30c5594e44f233cb0:create

create index halodb.idx_mpd_st_admin_route_api_last_modified_date on
    halodb.mpd_st_admin_route (
        api_last_modified_date
    );

