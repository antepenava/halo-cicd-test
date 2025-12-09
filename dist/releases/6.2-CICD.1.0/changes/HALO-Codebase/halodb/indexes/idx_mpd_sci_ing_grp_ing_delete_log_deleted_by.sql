-- liquibase formatted sql
-- changeset HALODB:1764329235412 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_ing_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_ing_delete_log_deleted_by.sql:null:b0348f128e1f1f06659e35263ae06bbdf1021506:create

create index halodb.idx_mpd_sci_ing_grp_ing_delete_log_deleted_by on
    halodb.mpd_sci_ing_grp_ing_delete_log (
        deleted_by
    );

