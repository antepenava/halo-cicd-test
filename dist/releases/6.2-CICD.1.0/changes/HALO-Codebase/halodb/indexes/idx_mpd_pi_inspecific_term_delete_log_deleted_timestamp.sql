-- liquibase formatted sql
-- changeset HALODB:1764329231306 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_inspecific_term_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_inspecific_term_delete_log_deleted_timestamp.sql:null:fab8660472d1fbff315a9d280f2b076e471eefd5:create

create index halodb.idx_mpd_pi_inspecific_term_delete_log_deleted_timestamp on
    halodb.mpd_pi_inspecific_term_delete_log (
        deleted_timestamp
    );

