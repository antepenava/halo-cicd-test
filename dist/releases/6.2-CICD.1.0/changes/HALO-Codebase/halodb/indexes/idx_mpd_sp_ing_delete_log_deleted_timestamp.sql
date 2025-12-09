-- liquibase formatted sql
-- changeset HALODB:1764329236937 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_delete_log_deleted_timestamp.sql:null:4626f590d69da7617417bf78b0753eb4e8a30a2b:create

create index halodb.idx_mpd_sp_ing_delete_log_deleted_timestamp on
    halodb.mpd_sp_ing_delete_log (
        deleted_timestamp
    );

