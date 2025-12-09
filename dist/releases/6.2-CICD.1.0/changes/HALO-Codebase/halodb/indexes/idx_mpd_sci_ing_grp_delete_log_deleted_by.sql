-- liquibase formatted sql
-- changeset HALODB:1764329235015 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_delete_log_deleted_by.sql:null:85ba676e90ef0a980c5dffa0b2dd1c6d4ae6e0aa:create

create index halodb.idx_mpd_sci_ing_grp_delete_log_deleted_by on
    halodb.mpd_sci_ing_grp_delete_log (
        deleted_by
    );

