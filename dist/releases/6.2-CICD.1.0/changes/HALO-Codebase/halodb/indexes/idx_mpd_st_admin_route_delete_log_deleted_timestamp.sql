-- liquibase formatted sql
-- changeset HALODB:1764329240076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_delete_log_deleted_timestamp.sql:null:27ae50775e73e44cb640f62e77a441399da58a0f:create

create index halodb.idx_mpd_st_admin_route_delete_log_deleted_timestamp on
    halodb.mpd_st_admin_route_delete_log (
        deleted_timestamp
    );

