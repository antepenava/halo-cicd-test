-- liquibase formatted sql
-- changeset HALODB:1764329229217 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_prev_dev_prd_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_prev_dev_prd_delete_log_deleted_rowid.sql:null:e84da136deb35d07ecfeabb54ca5136c1bb85ab3:create

create index halodb.idx_mpd_mp_prev_dev_prd_delete_log_deleted_rowid on
    halodb.mpd_mp_prev_dev_prd_delete_log (
        deleted_rowid
    );

