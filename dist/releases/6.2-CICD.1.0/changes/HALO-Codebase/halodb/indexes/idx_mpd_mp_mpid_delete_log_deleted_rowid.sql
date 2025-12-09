-- liquibase formatted sql
-- changeset HALODB:1764329224694 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_delete_log_deleted_rowid.sql:null:e25e791bd1a74cfa4c7381c0705d3d90171b7411:create

create index halodb.idx_mpd_mp_mpid_delete_log_deleted_rowid on
    halodb.mpd_mp_mpid_delete_log (
        deleted_rowid
    );

