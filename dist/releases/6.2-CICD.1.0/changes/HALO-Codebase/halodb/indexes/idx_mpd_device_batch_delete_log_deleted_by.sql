-- liquibase formatted sql
-- changeset HALODB:1764329218210 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_batch_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_batch_delete_log_deleted_by.sql:null:d12b2600dd4b3d3a41b274fc3d4e8c1d43c097e8:create

create index halodb.idx_mpd_device_batch_delete_log_deleted_by on
    halodb.mpd_device_batch_delete_log (
        deleted_by
    );

