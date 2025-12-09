-- liquibase formatted sql
-- changeset HALODB:1764329236875 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_delete_log_deleted_rowid.sql:null:1a0f50c15c187edce25d550ade3772aae8ce2e94:create

create index halodb.idx_mpd_sp_ing_delete_log_deleted_rowid on
    halodb.mpd_sp_ing_delete_log (
        deleted_rowid
    );

