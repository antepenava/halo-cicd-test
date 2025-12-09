-- liquibase formatted sql
-- changeset HALODB:1764329225505 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_name_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_name_delete_log_deleted_rowid.sql:null:54307b0db03513ea672c0a35671c73147c614a4b:create

create index halodb.idx_mpd_mp_name_delete_log_deleted_rowid on
    halodb.mpd_mp_name_delete_log (
        deleted_rowid
    );

