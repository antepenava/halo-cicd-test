-- liquibase formatted sql
-- changeset HALODB:1764329235481 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_ing_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_ing_delete_log_deleted_rowid.sql:null:199943467359c4c2795ca5111c77d530c9a64e2a:create

create index halodb.idx_mpd_sci_ing_grp_ing_delete_log_deleted_rowid on
    halodb.mpd_sci_ing_grp_ing_delete_log (
        deleted_rowid
    );

