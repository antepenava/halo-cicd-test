-- liquibase formatted sql
-- changeset HALODB:1764329231239 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_inspecific_term_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_inspecific_term_delete_log_deleted_rowid.sql:null:2250ac056185c41b1ef8ae5ad09ed1f3b152381a:create

create index halodb.idx_mpd_pi_inspecific_term_delete_log_deleted_rowid on
    halodb.mpd_pi_inspecific_term_delete_log (
        deleted_rowid
    );

