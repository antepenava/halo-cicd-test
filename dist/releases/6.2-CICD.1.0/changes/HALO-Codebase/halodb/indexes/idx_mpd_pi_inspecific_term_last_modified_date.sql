-- liquibase formatted sql
-- changeset HALODB:1764329231558 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_inspecific_term_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_inspecific_term_last_modified_date.sql:null:cd21b0b95d0c3ac78ed5d311b3c8e868cbe57a70:create

create index halodb.idx_mpd_pi_inspecific_term_last_modified_date on
    halodb.mpd_pi_inspecific_term (
        last_modified_date
    );

