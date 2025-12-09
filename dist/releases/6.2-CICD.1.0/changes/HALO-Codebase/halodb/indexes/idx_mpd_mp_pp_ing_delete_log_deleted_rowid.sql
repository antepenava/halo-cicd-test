-- liquibase formatted sql
-- changeset HALODB:1764329226981 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_ing_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_ing_delete_log_deleted_rowid.sql:null:b386562cf51ce7e1626b827c363a5789056a8728:create

create index halodb.idx_mpd_mp_pp_ing_delete_log_deleted_rowid on
    halodb.mpd_mp_pp_ing_delete_log (
        deleted_rowid
    );

