-- liquibase formatted sql
-- changeset HALODB:1764329241460 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_mfl_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_mfl_delete_log_deleted_timestamp.sql:null:b05b3abe9fbaffaea5377abfb6c35093204e7693:create

create index halodb.idx_mpd_st_mfl_delete_log_deleted_timestamp on
    halodb.mpd_st_mfl_delete_log (
        deleted_timestamp
    );

