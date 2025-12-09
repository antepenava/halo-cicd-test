-- liquibase formatted sql
-- changeset HALODB:1764329219079 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_delete_log_deleted_rowid.sql:null:9bd9d9e587b89248dad59b6c63139a11885dcb75:create

create index halodb.idx_mpd_device_devid_delete_log_deleted_rowid on
    halodb.mpd_device_devid_delete_log (
        deleted_rowid
    );

