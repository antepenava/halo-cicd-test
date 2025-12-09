-- liquibase formatted sql
-- changeset HALODB:1764329233045 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_delete_log_deleted_timestamp.sql:null:972b185dcf4340d86e7b6cf935961502b2d1f5bb:create

create index halodb.idx_mpd_pi_misspelling_delete_log_deleted_timestamp on
    halodb.mpd_pi_misspelling_delete_log (
        deleted_timestamp
    );

