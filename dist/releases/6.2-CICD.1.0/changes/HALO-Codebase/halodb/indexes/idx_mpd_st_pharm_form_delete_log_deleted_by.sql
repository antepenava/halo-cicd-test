-- liquibase formatted sql
-- changeset HALODB:1764329241834 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_delete_log_deleted_by.sql:null:35294301c76ba9988baa18d9123a8c98e0c48666:create

create index halodb.idx_mpd_st_pharm_form_delete_log_deleted_by on
    halodb.mpd_st_pharm_form_delete_log (
        deleted_by
    );

