-- liquibase formatted sql
-- changeset HALODB:1764329227724 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_phpid_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_phpid_delete_log_deleted_rowid.sql:null:3b11b35ed71a4be67c4430dc96c9edec4f7217e2:create

create index halodb.idx_mpd_mp_pp_phpid_delete_log_deleted_rowid on
    halodb.mpd_mp_pp_phpid_delete_log (
        deleted_rowid
    );

