-- liquibase formatted sql
-- changeset HALODB:1764329242706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_delete_log_deleted_timestamp.sql:null:a72e9850fe65f5a257a26f0c0af9abdb0127f3bc:create

create index halodb.idx_mpd_st_source_delete_log_deleted_timestamp on
    halodb.mpd_st_source_delete_log (
        deleted_timestamp
    );

