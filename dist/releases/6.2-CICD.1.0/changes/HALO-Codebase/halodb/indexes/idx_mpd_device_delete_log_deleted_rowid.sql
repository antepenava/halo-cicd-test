-- liquibase formatted sql
-- changeset HALODB:1764329218765 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_delete_log_deleted_rowid.sql:null:c49448c90551a81e38bf806f0275afec6bb3e1b0:create

create index halodb.idx_mpd_device_delete_log_deleted_rowid on
    halodb.mpd_device_delete_log (
        deleted_rowid
    );

