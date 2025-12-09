-- liquibase formatted sql
-- changeset HALODB:1764329245406 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_delete_log_deleted_by.sql:null:276aeef37bc9aeaf2cf20c2419a6aaa405a8f735:create

create index halodb.idx_mpd_substance_name_delete_log_deleted_by on
    halodb.mpd_substance_name_delete_log (
        deleted_by
    );

