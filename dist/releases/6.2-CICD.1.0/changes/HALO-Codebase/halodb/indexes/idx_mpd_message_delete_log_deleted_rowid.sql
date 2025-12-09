-- liquibase formatted sql
-- changeset HALODB:1764329220640 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_delete_log_deleted_rowid.sql:null:a4d917e44520dc324447a616fe228bd019e91621:create

create index halodb.idx_mpd_message_delete_log_deleted_rowid on
    halodb.mpd_message_delete_log (
        deleted_rowid
    );

