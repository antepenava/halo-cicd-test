-- liquibase formatted sql
-- changeset HALODB:1764329244821 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_substance_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_substance_delete_log_deleted_timestamp.sql:null:17a1d04dea308e36ecd56eb4ea8cb7af1a6f432f:create

create index halodb.idx_mpd_substance_group_substance_delete_log_deleted_timestamp on
    halodb.mpd_substance_group_substance_delete_log (
        deleted_timestamp
    );

