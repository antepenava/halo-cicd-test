-- liquibase formatted sql
-- changeset HALODB:1764329232918 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_delete_log_deleted_by.sql:null:d9e71980e4a21c771a58c69826d3002c4cd015d2:create

create index halodb.idx_mpd_pi_misspelling_delete_log_deleted_by on
    halodb.mpd_pi_misspelling_delete_log (
        deleted_by
    );

