-- liquibase formatted sql
-- changeset HALODB:1764329222600 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_group_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_group_delete_log_deleted_by.sql:null:707bc6bd4b11f93f6f94b270bc3fb5a454b5e3c7:create

create index halodb.idx_mpd_mp_group_delete_log_deleted_by on
    halodb.mpd_mp_group_delete_log (
        deleted_by
    );

