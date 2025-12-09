-- liquibase formatted sql
-- changeset HALODB:1764329247213 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_delete_log_deleted_by.sql:null:2913a8fc28b60dd5018bbfa324c5ecda60eb4613:create

create index halodb.idx_mpd_substance_subid_delete_log_deleted_by on
    halodb.mpd_substance_subid_delete_log (
        deleted_by
    );

