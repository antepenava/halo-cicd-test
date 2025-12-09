-- liquibase formatted sql
-- changeset HALODB:1764329229272 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_prev_dev_prd_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_prev_dev_prd_delete_log_deleted_timestamp.sql:null:59edbbefb561b3b89955712ee2dd2661429929f0:create

create index halodb.idx_mpd_mp_prev_dev_prd_delete_log_deleted_timestamp on
    halodb.mpd_mp_prev_dev_prd_delete_log (
        deleted_timestamp
    );

