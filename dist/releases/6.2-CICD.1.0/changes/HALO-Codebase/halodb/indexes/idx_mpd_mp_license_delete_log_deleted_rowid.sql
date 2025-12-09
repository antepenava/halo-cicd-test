-- liquibase formatted sql
-- changeset HALODB:1764329223956 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_delete_log_deleted_rowid.sql:null:0f4ca02a13bbaf6fa6d0680d1cea7f145a80e6a9:create

create index halodb.idx_mpd_mp_license_delete_log_deleted_rowid on
    halodb.mpd_mp_license_delete_log (
        deleted_rowid
    );

