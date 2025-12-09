-- liquibase formatted sql
-- changeset HALODB:1764329239954 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_delete_log_deleted_by.sql:null:aabfac4ae1fba9dc4f337bcdfe93c1a9c7a961a7:create

create index halodb.idx_mpd_st_admin_route_delete_log_deleted_by on
    halodb.mpd_st_admin_route_delete_log (
        deleted_by
    );

