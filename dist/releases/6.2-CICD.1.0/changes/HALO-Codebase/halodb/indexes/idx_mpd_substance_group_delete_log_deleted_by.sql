-- liquibase formatted sql
-- changeset HALODB:1764329244412 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_delete_log_deleted_by.sql:null:9d7caaffc21754904f54543c61be024c9f5b2a89:create

create index halodb.idx_mpd_substance_group_delete_log_deleted_by on
    halodb.mpd_substance_group_delete_log (
        deleted_by
    );

