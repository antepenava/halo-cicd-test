-- liquibase formatted sql
-- changeset HALODB:1764329224025 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_delete_log_deleted_timestamp.sql:null:3232a52932fb5433e1ddd71e03446ea5ec925c12:create

create index halodb.idx_mpd_mp_license_delete_log_deleted_timestamp on
    halodb.mpd_mp_license_delete_log (
        deleted_timestamp
    );

