-- liquibase formatted sql
-- changeset HALODB:1764329245458 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_delete_log_deleted_rowid.sql:null:423d69b649fd43b8ab85bc427c7c9b18bc404714:create

create index halodb.idx_mpd_substance_name_delete_log_deleted_rowid on
    halodb.mpd_substance_name_delete_log (
        deleted_rowid
    );

