-- liquibase formatted sql
-- changeset HALODB:1764329231847 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_device_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_device_delete_log_deleted_rowid.sql:null:854c8830bbbff97ad703bbc9ac99f5ce1ff02c56:create

create index halodb.idx_mpd_pi_link_device_delete_log_deleted_rowid on
    halodb.mpd_pi_link_device_delete_log (
        deleted_rowid
    );

