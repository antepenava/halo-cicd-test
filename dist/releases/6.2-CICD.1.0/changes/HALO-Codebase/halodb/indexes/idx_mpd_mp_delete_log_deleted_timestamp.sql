-- liquibase formatted sql
-- changeset HALODB:1764329222418 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_delete_log_deleted_timestamp.sql:null:a560097f72dd0098e83d379a4d46d89d7c42c8b4:create

create index halodb.idx_mpd_mp_delete_log_deleted_timestamp on
    halodb.mpd_mp_delete_log (
        deleted_timestamp
    );

