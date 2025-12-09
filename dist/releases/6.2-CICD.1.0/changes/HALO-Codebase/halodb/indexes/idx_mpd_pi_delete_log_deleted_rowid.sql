-- liquibase formatted sql
-- changeset HALODB:1764329230917 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_delete_log_deleted_rowid.sql:null:d2b4241f121728238a1ae0e433870092ad85785d:create

create index halodb.idx_mpd_pi_delete_log_deleted_rowid on
    halodb.mpd_pi_delete_log (
        deleted_rowid
    );

