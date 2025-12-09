-- liquibase formatted sql
-- changeset HALODB:1764329236501 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_delete_log_deleted_timestamp.sql:null:4455aeb1d861d4abeacd791d71245d1aeb947a0d:create

create index halodb.idx_mpd_sp_delete_log_deleted_timestamp on
    halodb.mpd_sp_delete_log (
        deleted_timestamp
    );

