-- liquibase formatted sql
-- changeset HALODB:1764329219133 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_delete_log_deleted_timestamp.sql:null:458f00f0eb49ca27e573ae848399ea8a3e0f6365:create

create index halodb.idx_mpd_device_devid_delete_log_deleted_timestamp on
    halodb.mpd_device_devid_delete_log (
        deleted_timestamp
    );

