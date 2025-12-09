-- liquibase formatted sql
-- changeset HALODB:1764329218707 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_device_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_device_delete_log_deleted_by.sql:null:f0b13a9a922f735e69d2a4d217b12d30640bafbf:create

create index halodb.idx_mpd_device_delete_log_deleted_by on
    halodb.mpd_device_delete_log (
        deleted_by
    );

