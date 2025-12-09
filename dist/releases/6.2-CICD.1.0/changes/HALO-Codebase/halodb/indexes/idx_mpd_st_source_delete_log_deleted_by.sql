-- liquibase formatted sql
-- changeset HALODB:1764329242582 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_delete_log_deleted_by.sql:null:4e57d77818c2fcc6ec365e26da5aca257015e86a:create

create index halodb.idx_mpd_st_source_delete_log_deleted_by on
    halodb.mpd_st_source_delete_log (
        deleted_by
    );

