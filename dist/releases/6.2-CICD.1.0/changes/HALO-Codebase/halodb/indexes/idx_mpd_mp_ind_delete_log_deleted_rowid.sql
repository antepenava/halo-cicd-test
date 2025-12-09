-- liquibase formatted sql
-- changeset HALODB:1764329223415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_ind_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_ind_delete_log_deleted_rowid.sql:null:3a9f4eab157641faf7aa4f8e23b44e912c426f5c:create

create index halodb.idx_mpd_mp_ind_delete_log_deleted_rowid on
    halodb.mpd_mp_ind_delete_log (
        deleted_rowid
    );

