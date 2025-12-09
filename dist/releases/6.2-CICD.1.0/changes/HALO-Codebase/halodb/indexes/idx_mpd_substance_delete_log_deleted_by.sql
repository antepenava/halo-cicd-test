-- liquibase formatted sql
-- changeset HALODB:1764329244023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_delete_log_deleted_by.sql:null:fc6681c70ff72ed429dbff34a7ec96c41b365001:create

create index halodb.idx_mpd_substance_delete_log_deleted_by on
    halodb.mpd_substance_delete_log (
        deleted_by
    );

