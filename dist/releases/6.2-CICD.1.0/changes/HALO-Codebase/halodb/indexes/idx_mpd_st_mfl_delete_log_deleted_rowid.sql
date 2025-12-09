-- liquibase formatted sql
-- changeset HALODB:1764329241409 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_mfl_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_mfl_delete_log_deleted_rowid.sql:null:f90b809a1195df8a8a14ec8495adfb51e121ab7d:create

create index halodb.idx_mpd_st_mfl_delete_log_deleted_rowid on
    halodb.mpd_st_mfl_delete_log (
        deleted_rowid
    );

