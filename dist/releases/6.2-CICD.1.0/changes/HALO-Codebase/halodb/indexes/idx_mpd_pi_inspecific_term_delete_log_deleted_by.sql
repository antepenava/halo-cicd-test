-- liquibase formatted sql
-- changeset HALODB:1764329231173 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_inspecific_term_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_inspecific_term_delete_log_deleted_by.sql:null:c054ae1215e23d07634408c118af59c9dfc899be:create

create index halodb.idx_mpd_pi_inspecific_term_delete_log_deleted_by on
    halodb.mpd_pi_inspecific_term_delete_log (
        deleted_by
    );

