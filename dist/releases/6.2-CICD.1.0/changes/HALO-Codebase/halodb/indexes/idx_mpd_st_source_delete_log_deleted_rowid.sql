-- liquibase formatted sql
-- changeset HALODB:1764329242642 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_delete_log_deleted_rowid.sql:null:e0487dc062c4e2c60951109053870301e7681de7:create

create index halodb.idx_mpd_st_source_delete_log_deleted_rowid on
    halodb.mpd_st_source_delete_log (
        deleted_rowid
    );

