-- liquibase formatted sql
-- changeset HALODB:1764329218281 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_batch_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_batch_delete_log_deleted_rowid.sql:null:e87370131c747bb9b804f0af4d2c31a942e4f35b:create

create index halodb.idx_mpd_device_batch_delete_log_deleted_rowid on
    halodb.mpd_device_batch_delete_log (
        deleted_rowid
    );

