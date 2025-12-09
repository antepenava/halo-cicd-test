-- liquibase formatted sql
-- changeset HALODB:1764329219017 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_devid_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_devid_delete_log_deleted_by.sql:null:b723ef280cc88020eb562863acff9e6f42b8df5b:create

create index halodb.idx_mpd_device_devid_delete_log_deleted_by on
    halodb.mpd_device_devid_delete_log (
        deleted_by
    );

