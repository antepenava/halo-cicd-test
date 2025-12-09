-- liquibase formatted sql
-- changeset HALODB:1764329240015 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_admin_route_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_admin_route_delete_log_deleted_rowid.sql:null:2f81b81753d4bd755453cc3c033736ee73235fbd:create

create index halodb.idx_mpd_st_admin_route_delete_log_deleted_rowid on
    halodb.mpd_st_admin_route_delete_log (
        deleted_rowid
    );

