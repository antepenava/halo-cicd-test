-- liquibase formatted sql
-- changeset HALODB:1764329241367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_mfl_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_mfl_delete_log_deleted_by.sql:null:703f66240787bde60dc1a1329616b9bd74b79195:create

create index halodb.idx_mpd_st_mfl_delete_log_deleted_by on
    halodb.mpd_st_mfl_delete_log (
        deleted_by
    );

