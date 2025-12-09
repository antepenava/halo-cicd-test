-- liquibase formatted sql
-- changeset HALODB:1764329228072 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_roa_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_roa_delete_log_deleted_rowid.sql:null:a0bc6ad93fa95faa308e6dc2a2b59af80c897920:create

create index halodb.idx_mpd_mp_pp_roa_delete_log_deleted_rowid on
    halodb.mpd_mp_pp_roa_delete_log (
        deleted_rowid
    );

