-- liquibase formatted sql
-- changeset HALODB:1764329222655 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_group_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_group_delete_log_deleted_rowid.sql:null:13f6042d48bc9dfa819d6d3f55e34c707786e69d:create

create index halodb.idx_mpd_mp_group_delete_log_deleted_rowid on
    halodb.mpd_mp_group_delete_log (
        deleted_rowid
    );

