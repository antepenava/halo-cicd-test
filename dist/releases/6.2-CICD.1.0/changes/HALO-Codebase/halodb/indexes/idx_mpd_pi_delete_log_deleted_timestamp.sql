-- liquibase formatted sql
-- changeset HALODB:1764329230977 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_delete_log_deleted_timestamp.sql:null:a44d7e102489bb58bc30018fb48e9a2bb7890a55:create

create index halodb.idx_mpd_pi_delete_log_deleted_timestamp on
    halodb.mpd_pi_delete_log (
        deleted_timestamp
    );

