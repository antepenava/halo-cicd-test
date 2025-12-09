-- liquibase formatted sql
-- changeset HALODB:1764329247354 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_delete_log_deleted_timestamp.sql:null:098b46a9f232a8b16ce0453429adb96c79a28633:create

create index halodb.idx_mpd_substance_subid_delete_log_deleted_timestamp on
    halodb.mpd_substance_subid_delete_log (
        deleted_timestamp
    );

