-- liquibase formatted sql
-- changeset HALODB:1764329244472 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_delete_log_deleted_rowid.sql:null:2ab157be8c596894fbc595d237ae0be5c52dedba:create

create index halodb.idx_mpd_substance_group_delete_log_deleted_rowid on
    halodb.mpd_substance_group_delete_log (
        deleted_rowid
    );

