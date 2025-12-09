-- liquibase formatted sql
-- changeset HALODB:1764329223472 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_ind_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_ind_delete_log_deleted_timestamp.sql:null:d79c2627cf911a618d403128b1d545dabfb25e7d:create

create index halodb.idx_mpd_mp_ind_delete_log_deleted_timestamp on
    halodb.mpd_mp_ind_delete_log (
        deleted_timestamp
    );

