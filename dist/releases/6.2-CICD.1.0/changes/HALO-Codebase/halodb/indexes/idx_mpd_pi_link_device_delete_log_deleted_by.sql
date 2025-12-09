-- liquibase formatted sql
-- changeset HALODB:1764329231791 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_device_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_device_delete_log_deleted_by.sql:null:a44e3607df25819048802b69196fe269f42d6fde:create

create index halodb.idx_mpd_pi_link_device_delete_log_deleted_by on
    halodb.mpd_pi_link_device_delete_log (
        deleted_by
    );

