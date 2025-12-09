-- liquibase formatted sql
-- changeset HALODB:1764329240532 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_slc.sql:null:b91f481c3037230341f7c805f622ef3c52c246d9:create

create index halodb.idx_mpd_st_admin_route_slc on
    halodb.mpd_st_admin_route (
        sender_local_code
    );

