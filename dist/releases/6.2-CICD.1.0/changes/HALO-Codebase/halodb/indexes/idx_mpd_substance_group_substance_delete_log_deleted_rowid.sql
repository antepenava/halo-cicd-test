-- liquibase formatted sql
-- changeset HALODB:1764329244764 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_substance_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_substance_delete_log_deleted_rowid.sql:null:b5238036800762f29750084df3d4c5f6aa0cf72f:create

create index halodb.idx_mpd_substance_group_substance_delete_log_deleted_rowid on
    halodb.mpd_substance_group_substance_delete_log (
        deleted_rowid
    );

