-- liquibase formatted sql
-- changeset HALODB:1764329240467 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_name.sql:null:943b3b9f4f75d38a5f68f564b7ed68cc9e1b4288:create

create index halodb.idx_mpd_st_admin_route_name on
    halodb.mpd_st_admin_route (
        admin_route_name
    );

