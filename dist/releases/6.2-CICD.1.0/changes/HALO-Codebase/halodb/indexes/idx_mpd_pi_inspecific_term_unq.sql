-- liquibase formatted sql
-- changeset HALODB:1764329231616 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_inspecific_term_unq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_inspecific_term_unq.sql:null:817a6b14a7c11b0427c3c54073eb38427b875a99:create

create unique index halodb.idx_mpd_pi_inspecific_term_unq on
    halodb.mpd_pi_inspecific_term (
        inspecific_term,
        nullified_date
    );

