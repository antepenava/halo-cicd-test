-- liquibase formatted sql
-- changeset HALODB:1764329235092 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_delete_log_deleted_rowid.sql:null:8c69e43a82625c027dd6212093800f9f2f7fd221:create

create index halodb.idx_mpd_sci_ing_grp_delete_log_deleted_rowid on
    halodb.mpd_sci_ing_grp_delete_log (
        deleted_rowid
    );

