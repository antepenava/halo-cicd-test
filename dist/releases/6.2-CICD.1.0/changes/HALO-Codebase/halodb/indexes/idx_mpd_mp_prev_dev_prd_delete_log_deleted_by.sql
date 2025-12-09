-- liquibase formatted sql
-- changeset HALODB:1764329229170 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_prev_dev_prd_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_prev_dev_prd_delete_log_deleted_by.sql:null:908c1f3360f1b1a9d8bd1dbac39e867c1958c461:create

create index halodb.idx_mpd_mp_prev_dev_prd_delete_log_deleted_by on
    halodb.mpd_mp_prev_dev_prd_delete_log (
        deleted_by
    );

