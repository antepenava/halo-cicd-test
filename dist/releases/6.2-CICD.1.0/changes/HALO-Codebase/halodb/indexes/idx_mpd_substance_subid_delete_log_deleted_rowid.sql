-- liquibase formatted sql
-- changeset HALODB:1764329247290 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_delete_log_deleted_rowid.sql:null:dc62cd0b8474080db46fc7f1dedd20ac9e7275ce:create

create index halodb.idx_mpd_substance_subid_delete_log_deleted_rowid on
    halodb.mpd_substance_subid_delete_log (
        deleted_rowid
    );

