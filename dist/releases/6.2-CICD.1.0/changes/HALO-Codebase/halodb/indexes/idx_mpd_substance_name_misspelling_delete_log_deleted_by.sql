-- liquibase formatted sql
-- changeset HALODB:1764329245810 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_delete_log_deleted_by.sql:null:f7f9737a9914b238549c80e685a70290b1ee41e1:create

create index halodb.idx_mpd_substance_name_misspelling_delete_log_deleted_by on
    halodb.mpd_substance_name_misspelling_delete_log (
        deleted_by
    );

