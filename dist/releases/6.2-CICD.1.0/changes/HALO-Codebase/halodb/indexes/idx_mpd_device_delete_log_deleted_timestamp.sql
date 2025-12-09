-- liquibase formatted sql
-- changeset HALODB:1764329218829 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_delete_log_deleted_timestamp.sql:null:803316d96d331edc510e7319ef4b712114324bb3:create

create index halodb.idx_mpd_device_delete_log_deleted_timestamp on
    halodb.mpd_device_delete_log (
        deleted_timestamp
    );

