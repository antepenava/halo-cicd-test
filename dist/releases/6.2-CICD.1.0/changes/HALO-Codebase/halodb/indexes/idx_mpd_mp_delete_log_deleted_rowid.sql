-- liquibase formatted sql
-- changeset HALODB:1764329222359 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_delete_log_deleted_rowid.sql:null:7332b254d307a55e79c5e68bf9b83251a825a2d7:create

create index halodb.idx_mpd_mp_delete_log_deleted_rowid on
    halodb.mpd_mp_delete_log (
        deleted_rowid
    );

