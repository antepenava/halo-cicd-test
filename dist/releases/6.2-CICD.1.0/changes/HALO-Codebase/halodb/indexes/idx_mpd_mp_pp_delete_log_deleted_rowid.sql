-- liquibase formatted sql
-- changeset HALODB:1764329226561 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_delete_log_deleted_rowid.sql:null:fa67608f0bab3e5edc234d117d886dd1ab8bd4bb:create

create index halodb.idx_mpd_mp_pp_delete_log_deleted_rowid on
    halodb.mpd_mp_pp_delete_log (
        deleted_rowid
    );

