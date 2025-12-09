-- liquibase formatted sql
-- changeset HALODB:1764329235159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_delete_log_deleted_timestamp.sql:null:4bf663d61612b1ba550ade6dc10bd8ef24cae442:create

create index halodb.idx_mpd_sci_ing_grp_delete_log_deleted_timestamp on
    halodb.mpd_sci_ing_grp_delete_log (
        deleted_timestamp
    );

