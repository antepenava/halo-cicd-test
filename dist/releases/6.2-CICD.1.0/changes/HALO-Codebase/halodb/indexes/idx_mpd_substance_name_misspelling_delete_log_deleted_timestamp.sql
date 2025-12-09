-- liquibase formatted sql
-- changeset HALODB:1764329245920 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_delete_log_deleted_timestamp.sql:null:2806e9791c7e1dc4d3d3a240d6c3ef6a7d5e0c37:create

create index halodb.idx_mpd_substance_name_misspelling_delete_log_deleted_timestamp on
    halodb.mpd_substance_name_misspelling_delete_log (
        deleted_timestamp
    );

