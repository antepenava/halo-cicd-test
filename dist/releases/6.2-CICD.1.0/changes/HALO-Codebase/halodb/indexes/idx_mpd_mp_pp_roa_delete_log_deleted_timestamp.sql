-- liquibase formatted sql
-- changeset HALODB:1764329228113 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_roa_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_roa_delete_log_deleted_timestamp.sql:null:55f8e54d024efcbac7da5957edfb92a977512845:create

create index halodb.idx_mpd_mp_pp_roa_delete_log_deleted_timestamp on
    halodb.mpd_mp_pp_roa_delete_log (
        deleted_timestamp
    );

