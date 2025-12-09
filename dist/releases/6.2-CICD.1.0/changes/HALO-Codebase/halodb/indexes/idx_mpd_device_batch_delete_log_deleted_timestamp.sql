-- liquibase formatted sql
-- changeset HALODB:1764329218349 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_batch_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_batch_delete_log_deleted_timestamp.sql:null:c40f76d6d9c9d7d05a4ab3b813608e65472ba810:create

create index halodb.idx_mpd_device_batch_delete_log_deleted_timestamp on
    halodb.mpd_device_batch_delete_log (
        deleted_timestamp
    );

