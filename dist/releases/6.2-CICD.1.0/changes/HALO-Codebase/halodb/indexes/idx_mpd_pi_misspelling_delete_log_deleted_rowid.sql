-- liquibase formatted sql
-- changeset HALODB:1764329232984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_delete_log_deleted_rowid.sql:null:8e99245c9de3eedd649f94bf95da0c5f6ae983b7:create

create index halodb.idx_mpd_pi_misspelling_delete_log_deleted_rowid on
    halodb.mpd_pi_misspelling_delete_log (
        deleted_rowid
    );

