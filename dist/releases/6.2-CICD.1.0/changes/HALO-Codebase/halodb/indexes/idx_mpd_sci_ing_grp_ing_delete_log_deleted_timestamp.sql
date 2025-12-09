-- liquibase formatted sql
-- changeset HALODB:1764329235543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_ing_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_ing_delete_log_deleted_timestamp.sql:null:d32f075963b09e1c4f44d7400ac585cb6767b972:create

create index halodb.idx_mpd_sci_ing_grp_ing_delete_log_deleted_timestamp on
    halodb.mpd_sci_ing_grp_ing_delete_log (
        deleted_timestamp
    );

