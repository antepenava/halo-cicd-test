-- liquibase formatted sql
-- changeset HALODB:1764329221784 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_atc_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_atc_delete_log_deleted_rowid.sql:null:9ee1b7c93a8e64fd9f03d2de024ebd9658b54be1:create

create index halodb.idx_mpd_mp_atc_delete_log_deleted_rowid on
    halodb.mpd_mp_atc_delete_log (
        deleted_rowid
    );

