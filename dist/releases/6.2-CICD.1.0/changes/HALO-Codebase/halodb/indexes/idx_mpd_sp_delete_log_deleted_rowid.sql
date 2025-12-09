-- liquibase formatted sql
-- changeset HALODB:1764329236439 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_delete_log_deleted_rowid.sql:null:6a0f8ba82aaf22bf64522031a051bbdd171bd367:create

create index halodb.idx_mpd_sp_delete_log_deleted_rowid on
    halodb.mpd_sp_delete_log (
        deleted_rowid
    );

