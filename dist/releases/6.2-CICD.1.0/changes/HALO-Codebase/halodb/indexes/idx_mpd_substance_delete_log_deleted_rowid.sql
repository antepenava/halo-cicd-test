-- liquibase formatted sql
-- changeset HALODB:1764329244082 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_delete_log_deleted_rowid.sql:null:42d2bd0d8f01b874eee260743027aa313a0b53f0:create

create index halodb.idx_mpd_substance_delete_log_deleted_rowid on
    halodb.mpd_substance_delete_log (
        deleted_rowid
    );

