-- liquibase formatted sql
-- changeset HALODB:1764329236806 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_ing_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_ing_delete_log_deleted_by.sql:null:2a29a61470e94172e3462633c055757676855c77:create

create index halodb.idx_mpd_sp_ing_delete_log_deleted_by on
    halodb.mpd_sp_ing_delete_log (
        deleted_by
    );

