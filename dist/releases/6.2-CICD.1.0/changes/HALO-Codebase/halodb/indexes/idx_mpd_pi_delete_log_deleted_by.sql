-- liquibase formatted sql
-- changeset HALODB:1764329230853 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_delete_log_deleted_by.sql:null:5b6d7a4a5823ad3da28a1165a49d8b3ce91b6165:create

create index halodb.idx_mpd_pi_delete_log_deleted_by on
    halodb.mpd_pi_delete_log (
        deleted_by
    );

